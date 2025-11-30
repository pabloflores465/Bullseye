//
//  ContentView.swift
//  Bullseye
//
//  Created by GP on 26/11/25.
//

import SwiftUI

struct ContentView: View {
  
  @State private var game = GameModel()
  private let imageSize: CGFloat = 150
  
  var body: some View {
    VStack {
      Image("bullseye-with-target-symbol")
        .resizable()
        .frame(width: imageSize, height: imageSize)
      
      VStack(spacing: 4) {
        Text("Pegale al blanco para ganar")
          .font(.footnote)
          .kerning(2.0)
        
        Text("\(game.targetValue)")
          .foregroundStyle(.blue)
          .fontWeight(.black)
          .font(.largeTitle)
      }
      .multilineTextAlignment(.center)
      
      Slider(value: $game.sliderValue, in: Double(GameModel.minRange)...Double(GameModel.maxRange)) {
        Text("barra")
      } minimumValueLabel: {
        Text("\(GameModel.minRange)")
          .bold()
      } maximumValueLabel: {
        Text("\(GameModel.maxRange)")
          .bold()
      }
      .onChange(of: game.sliderValue){
        game.currentState = .waiting
      }
      
      Button("Hit Me"){
        game.shoot()
      }
      .buttonStyle(.bordered)
      
      // Mostrar resultado basado en el estado
      switch game.currentState {
      case .waiting:
        Text("Mueve el slider y presiona Hit Me")
          .foregroundStyle(.gray)
      case .hit:
        Text("¡Le diste al blanco!")
          .foregroundStyle(.green)
          .bold()
          .task {
            await game.hit()
          }
      case .miss(let value):
        Text("Fallaste, mejor prueba de nuevo, le diste al: \(value)")
          .foregroundStyle(.red)
          .task {
            await game.miss()
          }
      }
      
      GeometryReader { geometry in
        HStack {
          Text("Score: \(game.score)")
            .font(.title2)
            .fontWeight(.heavy)
          Spacer(minLength: geometry.size.width * 0.2)
          Text("Round: \(game.round)")
            .font(.title2)
            .fontWeight(.heavy)
        }
      }
      .frame(height: 30)
    }
    .padding()
    .alert("Bienvenido a Bullseye",
      isPresented: $game.welcome,
      actions: {
        Button("Cerrar"){
          game.welcome = false
        }
      },
      message: {
        Text("Dale a tu objetivo para ganar!!!, suerte")
      }
    )
  }
}

#Preview {
  ContentView()
}
