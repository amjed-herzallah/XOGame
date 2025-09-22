//
//  ViewController.swift
//  XO Game
//
//  Created by Muhamed Alkhatib on 20/08/2020.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var position8: UIButton!
    @IBOutlet weak var position7: UIButton!
    @IBOutlet weak var position6: UIButton!
    @IBOutlet weak var position5: UIButton!
    @IBOutlet weak var position4: UIButton!
    @IBOutlet weak var position3: UIButton!
    @IBOutlet weak var position2: UIButton!
    @IBOutlet weak var position1: UIButton!
    @IBOutlet weak var position0: UIButton!
    @IBOutlet weak var winnerLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        resetGame()
    }
    var player = Int.random(in: 1...2)
    var gameState = [0,0,0
                     ,0,0,0
                     ,0,0,0]
    var winnerCase = [[0,1,2] , [3,4,5] , [6,7,8] , [0,3,6] , [1,4,7] , [2,5,8] , [0,4,8] , [2,4,6]]
    var isActive =  true
    
    
    
    @IBAction func xoButton(_ sender: UIButton) {
        addPosition(button: sender)
    }
    
    @IBAction func playAgainButton(_ sender: UIButton) {
        resetGame()
    }
    func resetGame(){
        position0.setImage(nil, for: .normal)
        position1.setImage(nil, for: .normal)
        position2.setImage(nil, for: .normal)
        position3.setImage(nil, for: .normal)
        position4.setImage(nil, for: .normal)
        position5.setImage(nil, for: .normal)
        position6.setImage(nil, for: .normal)
        position7.setImage(nil, for: .normal)
        position8.setImage(nil, for: .normal)
        winnerLabel.text = " "
        isActive = true
        for  i in 0...8{
            gameState[i] = 0
        }

    }
    func addPosition(button : UIButton){
        if isActive == true{
            if(button.image(for: .normal) == nil)
            {
                if(player == 1)
                {
                    button.setImage(UIImage(named: "x3"), for: .normal)
                }
                else if(player == 2)
                {
                    button.setImage(UIImage(named: "o2"), for: .normal)
                }
            }
            gameState[button.tag] =  player
            detrmineWinner()
            
            if(player == 1)
            {
                player  = 2
            }
            else if player == 2{
                player = 1
            }
        }
    }
     
    func detrmineWinner(){
        for i in winnerCase{
            if gameState[i[0]] == gameState[i[1]] && gameState[i[1]] == gameState[i[2]] && gameState[i[2]] != 0{
                winnerLabel.text = "Player \(player) is winner"
                isActive = false
            }
        }
    }
    
}

