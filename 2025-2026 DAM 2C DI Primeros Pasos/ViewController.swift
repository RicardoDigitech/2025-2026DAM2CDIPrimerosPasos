//
//  ViewController.swift
//  2025-2026 DAM 2C DI Primeros Pasos
//
//  Created by Ricardo on 5/11/25.
//

import Toast
import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var lblVeces: UILabel!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!

    var contador: Int!
    var listaUsuarios: [UsuarioModel]!

    override func viewDidLoad() {
        super.viewDidLoad()
        contador = 0
        listaUsuarios = []
        print("Estoy en \(#function) del principal")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        print("Estoy en \(#function) del principal")
    }
    
    override func viewDidAppear(_ animated: Bool) {
        print("Estoy en \(#function) del principal")
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        print("Estoy en \(#function) del principal")
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        print("Estoy en \(#function) del principal")
    }

    @IBAction func btnAprieta(_ sender: Any) {
        contador += 1
        lblVeces.text = "\(String(contador)) veces"
        self.view.makeToast(
            "Has pulsado el botón",
            duration: 3,
            position: .bottom
        )
    }

    @IBAction func btnRegistrar(_ sender: Any) {
        let usuario: UsuarioModel = UsuarioModel(
            email: txtEmail.text!,
            password: txtPassword.text!
        )
        listaUsuarios.append(usuario)
        self.view.makeToast(
            "Usuario: \(usuario.email) / Password: \(usuario.password)",
            duration: 1,
            position: .bottom
        )

        let resultado: Double = 16.2

        switch resultado {
        case 0.0...18.5:
            print("Bajo peso")
            break
        default:
            print("Peso normal")
            break
        }

    }

}
