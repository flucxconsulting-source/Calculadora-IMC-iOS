//
//  ViewController.swift
//  Calculadora-IMC
//
//  Created by Turno Mananas on 16/11/2026.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var heightLabel: UILabel!
    @IBOutlet weak var weightLabel: UILabel!
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var resultLabel: UILabel!
    @IBOutlet weak var resultDescriptionLabel: UILabel!
    
    var height = 160.0
    var weight = 70.0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func heightChanged(_ sender: UISlider) {
        height = Double(sender.value).rounded()
        heightLabel.text = "\(Int(height))"
    }
    
    @IBAction func weightChanged(_ sender: UIStepper) {
        weight = sender.value
        weightLabel.text = "\(Int(weight))"
    }
    
    @IBAction func calculateBMI(_ sender: Any) {
        let heightInMeters = height / 100
        let result = weight / pow(heightInMeters, 2)
        resultLabel.text = String(format: "%.2f", result)
        
        switch result {
        case 00.0..<18.5:
            resultDescriptionLabel.text = "Bajo peso"
            contentView.backgroundColor = UIColor.bmiUnderweight
        case 18.5..<25.0:
            resultDescriptionLabel.text = "Peso normal"
            contentView.backgroundColor = UIColor.bmiNormal
        case 25.0..<30.0:
            resultDescriptionLabel.text = "Sobrepeso"
            contentView.backgroundColor = UIColor.bmiOverweight
        case 30.0..<35.0:
            resultDescriptionLabel.text = "Obesidad"
            contentView.backgroundColor = UIColor.bmiObesity
        default:
            resultDescriptionLabel.text = "Obesidad extrema"
            contentView.backgroundColor = UIColor.bmiExtremeObesity
        }
    }
}

