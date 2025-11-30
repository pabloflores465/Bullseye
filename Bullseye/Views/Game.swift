//
//  Game.swift
//  Bullseye
//
//  Created by GP on 28/11/25.
//

import Foundation

enum GameState {
  case waiting        // Esperando que el jugador dispare
  case hit            // Le dió al blanco
  case miss(Int)      // Falló, con el valor que dió
}

@Observable
class GameModel {
  // Constantes del juego
  static let defaultSliderValue: Double = 50
  static let minRange = 0
  static let maxRange = 100
  
  // Variables que cambian durante el juego
  var sliderValue: Double = GameModel.defaultSliderValue
  var targetValue: Int = Int.random(in: GameModel.minRange...GameModel.maxRange)
  var currentState: GameState = .waiting
  var welcome: Bool = true
  var round: Int = 0
  var score: Int = 0
  
  func shoot() {
    let shootValue = Int(sliderValue.rounded())
    print("Disparando: slider=\(shootValue), target=\(targetValue)")
    
    if targetValue == shootValue {
      currentState = .hit
    } else {
      currentState = .miss(shootValue)
    }
  }
  
  func nextRound() async {
    round += 1
    
    // Esperar antes de generar nuevo target
    try? await Task.sleep(for: .seconds(1.5))
    targetValue = Int.random(in: GameModel.minRange...GameModel.maxRange)
    currentState = .waiting
  }
  
  func hit() async {
    score += 100
    await nextRound()
  }
  
  func miss() async {
    await nextRound()
  }
}
