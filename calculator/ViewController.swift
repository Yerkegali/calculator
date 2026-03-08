//
//  ViewController.swift
//  calculator
//
//  Created by Erkegali on 08/03/2026.
//

import UIKit

class ViewController: UIViewController {

    let label: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.font = .systemFont(ofSize: 22, weight: .bold)
        label.text = "0"
        return label
    }()
    
    let textField1: UITextField = {
        let tf = UITextField()
        tf.textColor = .black
        tf.font = .systemFont(ofSize: 22, weight: .bold)
        tf.placeholder = "Введите число"
        tf.borderStyle = .bezel
        tf.keyboardType = .numberPad
        return tf
    }()
    
    let textField2: UITextField = {
        let tf = UITextField()
        tf.textColor = .black
        tf.font = .systemFont(ofSize: 22, weight: .bold)
        tf.placeholder = "Введите число"
        tf.borderStyle = .bezel
        tf.keyboardType = .numberPad
        return tf
    }()
    
    let plusButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.setTitle("+", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 40, weight: .bold)
        button.layer.cornerRadius = 10
        return button
    }()
    
    let minusButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.setTitle("-", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 40, weight: .bold)
        button.layer.cornerRadius = 10
        return button
    }()
    
    let multiplyButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.setTitle("*", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 40, weight: .bold)
        button.layer.cornerRadius = 10
        return button
    }()
    
    let divideButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.setTitle("/", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 40, weight: .bold)
        button.layer.cornerRadius = 10
        return button
    }()
    
    override func viewDidLoad() {
        
        view.backgroundColor = .white
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        setupViews()
        setupConstraints()
        
        self.view.fillSuperview()
        
    }
    
}

extension ViewController {
    
    func setupViews() {
        [label, textField1, textField2, plusButton, minusButton, multiplyButton, divideButton].forEach() {
            self.view.addSubview($0)
        }
        
        plusButton.addTarget(self, action: #selector(plusButtonTapped), for: .touchUpInside)
        minusButton.addTarget(self, action: #selector(minusButtonTapped), for: .touchUpInside)
        multiplyButton.addTarget(self, action: #selector(multiplyButtonTapped), for: .touchUpInside)
        divideButton.addTarget(self, action: #selector(divideButtonTapped), for: .touchUpInside)
    }
    
    func setupConstraints() {
        label.anchor(top: view.safeAreaLayoutGuide.topAnchor, leading: view.leadingAnchor, bottom: nil, trailing: view.trailingAnchor, padding: .init(top: 40, left: 20, bottom: 0, right: 20))
        label.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        textField1.anchor(top: label.bottomAnchor, leading: view.leadingAnchor, bottom: nil, trailing: view.trailingAnchor, padding: .init(top: 20, left: 20, bottom: 0, right: 20))
        textField1.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        textField2.anchor(top: textField1.bottomAnchor, leading: view.leadingAnchor, bottom: nil, trailing: view.trailingAnchor, padding: .init(top: 20, left: 20, bottom: 0, right: 20))
        textField2.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        plusButton.anchor(top: textField2.bottomAnchor, leading: view.leadingAnchor, bottom: nil, trailing: view.trailingAnchor, padding: .init(top: 20, left: 20, bottom: 0, right: 20))
        plusButton.setHeight(40)
        
        minusButton.anchor(top: plusButton.bottomAnchor, leading: plusButton.leadingAnchor, bottom: nil, trailing: plusButton.trailingAnchor, padding: .init(top: 20, left: 0, bottom: 0, right: 00))
        minusButton.setHeight(40)
        
        multiplyButton.anchor(top: minusButton.bottomAnchor, leading: minusButton.leadingAnchor, bottom: nil, trailing: minusButton.trailingAnchor, padding: .init(top: 20, left: 0, bottom: 0, right: 0))
        multiplyButton.setHeight(40)
        
        divideButton.anchor(top: multiplyButton.bottomAnchor, leading: multiplyButton.leadingAnchor, bottom: nil, trailing: multiplyButton.trailingAnchor, padding: .init(top: 20, left: 0, bottom: 0, right: 0))
        divideButton.setHeight(40)
        
    }
    
    @objc func plusButtonTapped(_ sender: Any) {
        
        let a = textField1.text!
        let b = textField2.text!
        
        if let numberA = Int(a), let numberB = Int(b) {
            let sum = numberA + numberB
            label.text = "\(sum)"
        } else {
            label.text = "Please enter valid numbers"
        }
           
    }
    
    @objc func minusButtonTapped(_ sender: Any) {
        
        let a = textField1.text!
        let b = textField2.text!
        
        guard let numberA = Int(a), let numberB = Int(b) else {
            label.text = "Please enter valid numbers"
            return
        }
        let sum = numberA - numberB
        label.text = "\(sum)"
    }
    
    @objc func multiplyButtonTapped(_ sender: Any) {
        
        let a = textField1.text!
        let b = textField2.text!
        
        guard let numberA = Int(a), let numberB = Int(b) else {
            label.text = "Please enter valid numbers"
            return
        }
        let sum = numberA * numberB
        label.text = "\(sum)"
    }
    
    @objc func divideButtonTapped(_ sender: Any) {
        
        let a = textField1.text!
        let b = textField2.text!
        
        guard let numberA = Int(a), let numberB = Int(b) else {
            label.text = "Please enter valid numbers"
            return
        }
        let sum = numberA / numberB
        label.text = "\(sum)"
           
    }
    
}
