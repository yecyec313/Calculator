//
//  ViewController.swift
//  Calculator
//
//  Created by muhammadali on 2/18/1404 AP.
//

import UIKit
enum Operator{
    case divide
    case minus
    case plus
    case multiply
    case remain
    
}
class ViewController: UIViewController {
    var calOp: Operator?
    
    @IBAction func equal(_ sender: UIButton) {
        guard let calOp else{return}
        if(calOp == .minus && !myList.isEmpty ){
            bMinus.makeA()
            myList2.append(amount )
        }else if (calOp == .plus){
            bPlus.makeA()
            myList.append(amount)
        }else{
            myList.append(amount)

        }
        
        switch calOp {
        case .divide:
            return
        case .minus:
            var result:Double = 0
            for i1 in myList{
                result += i1
            }
            var result1:Double = 0
            for i in myList2{
                result1 += i
            }
            amount = result - result1
            myList.removeAll()
            myList2.removeAll()
        case .plus:
            if(myList2.isEmpty){
                var result2:Double = 0
                for i in myList{
                    result2 += i
                }
                amount = result2
                myList.removeAll()
            }else {
                var result3:Double = 0
                for i in myList{
                    result3 += i
                }
            
                myList.removeAll()
                var result12:Double = 0
                for i in myList2{
                    result12 += i
                }
                amount = result3 - result12
                myList2.removeAll()
            }
            
          
        case .multiply:
            return
        case .remain:
            return
        }
        
    }
    @IBAction func bdou(_ sender: UIButton) {
        calOp = .remain
    }
    @IBAction func bRem(_ sender: UIButton) {
        calOp = .divide
    }
    @IBAction func bZ(_ sender: UIButton) {
        calOp = .multiply
    }
    @IBAction func bMinus(_ sender: UIButton) {
        bMinus.makeB()
        bPlus.makeA()
        if(calOp == .minus && !myList.isEmpty){
//            amount *= -1
            myList2.append(amount )
        }else {
            myList.append(amount)
            
        }
        calOp = .minus
        amount = 0
    }
    @IBAction func b7(_ sender: UIButton) {
        amount = (amount*10) + 7
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount * -1)        }
        
    }
    
    @IBAction func b8(_ sender: UIButton) {
        amount = (amount*10) + 8
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount * -1)
//        }
    }
    
    @IBAction func b4(_ sender: UIButton) {
        amount = (amount*10) + 4
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount * -1)        }
    }
    
    @IBAction func b9(_ sender: UIButton) {
         amount = (amount*10) + 9
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount * -1)        }
    }
    
    @IBAction func b5(_ sender: UIButton) {
         amount = (amount*10) + 5
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount * -1)        }
    }
    @IBAction func b0(_ sender: UIButton) {
        amount = (amount*10) + 0
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount)
//        }
    }
    
    @IBAction func b3(_ sender: UIButton) {
        amount = (amount*10) + 3
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount * -1)        }
    }
    @IBAction func b2(_ sender: UIButton) {
        amount = (amount*10) + 2
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount * -1)        }
    }
    @IBAction func b6(_ sender: UIButton) {
        amount = (amount*10) + 6
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount) 
//        }
    }
    @IBAction func b1(_ sender: UIButton) {
        amount = (amount*10) + 1
//        if(calOp == .minus){
//            myList2.removeAll()
//            myList2.append(amount * -1)
//        }
    }
    
    @IBAction func b12(_ sender: UIButton) {
        amount *= -1
    }
    
    @IBAction func bAC(_ sender: UIButton) {
        calOp = nil
        myList.removeAll()
        amount = 0
        
    }
    @IBAction func bPlus(_ sender: UIButton) {
        bPlus.makeB()
        bMinus.makeA()
        if(calOp == .plus){
            myList.append(amount)
        }else if( calOp == .minus && !myList.isEmpty){
            myList2.append(amount )
        }else if(calOp == nil){
            myList.append(amount)
        }else{
            myList.append(amount)
        }
        calOp = .plus
        amount = 0
        
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    var myList2:[Double] = []
    var myList:[Double] = []
    @IBOutlet weak var label1: UILabel!
    @IBOutlet weak var bMinus: UIButton!
    
    @IBOutlet weak var b3: UIButton!
    
    @IBOutlet weak var b00: UIButton!
    @IBOutlet weak var b0: UIButton!
    @IBOutlet weak var bT: UIButton!
    @IBOutlet weak var bPlus: UIButton!
    @IBOutlet weak var b2: UIButton!
    @IBOutlet weak var b1: UIButton!
    
    @IBOutlet weak var b6: UIButton!
    
    @IBOutlet weak var b8: UIButton!
    @IBOutlet weak var b14: UIButton!
    
    @IBOutlet weak var b5: UIButton!
    @IBOutlet weak var b4: UIButton!
    @IBOutlet weak var buttonZ: UIButton!
    @IBOutlet weak var b9: UIButton!
    @IBOutlet weak var b7: UIButton!
    @IBOutlet weak var b13: UIButton!
    @IBOutlet weak var b12: UIButton!
    @IBOutlet weak var bAC: UIButton!
    var amount: Double = 0 {
        didSet{
            label1.text = "\(amount)"
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        label1.text = "\(amount)"
        // Do any additional setup after loading the view.
        b1.makeRound()
        b2.makeRound()
        b4.makeRound()
        b3.makeRound()
        b5.makeRound()
        b6.makeRound()
        b7.makeRound()
        b8.makeRound()
        b9.makeRound()
        b0.makeRound()
        b00.makeRound()
        bT.makeRound()
        bPlus.makeRound()
        bMinus.makeRound()
        buttonZ.makeRound()
        b14.makeRound()
        b12.makeRound()
        b13.makeRound()
        bAC.makeRound()
        
        


        
        
    }


}
//extension Double {
//    mutating func minus1(){
//
//    }
//}
extension UIButton {
    func makeRound(){
        self.layer.cornerRadius = self.bounds.height / 2
        self.clipsToBounds = true
    }
    func makeB(){
        self.backgroundColor = .white
        self.tintColor = .black    }
    func makeA(){
        self.backgroundColor = .systemOrange
        self.tintColor = .systemBackground  }
}
