//
//  main.swift
//  AtividadeAvaliativaNivelamento
//
//  Created by Oliveira, Felipe Joaquim de on 07/04/26.
//

import Foundation

struct Contato {
    
    var id: Int
    var nome: String
    var email: String
    var telefone: String
    var idade: Int
    
}

var listaRegistros: [Contato] = []

repeat{
    
    print("==============================")
    print("         MENU PRINCIPAL       ")
    print("==============================")
    
    print("1 - CADASTRAR CONTATO")
    print("2 - LISTAR CONTATOS")
    print("3 - REMOVER CONTATO")
    print("4 - EDITAR CONTATO")
    print("5 - SAIR")
    
    let escolha:String = readLine() ?? ""
    
    switch escolha {
    case "1":
        cadastrarContato()
        break
    case "2":
        listarContatos()
        break
    case "3":
        removerContato()
        break
    case "4":
        editarContato()
        break
    default:
        print("Saindo...")
        exit(0)
    }
    
}while true


//funcao para cadastrar
func cadastrarContato(){
    
    var novoContato:Contato = Contato(id: 0,nome: "", email: "", telefone: "", idade: 0)
    
    print("Digite o nome:")
    novoContato.nome = readLine() ?? ""
    
    if(verificaMesmoNome(novoContato.nome, listaRegistros) == true){
        print("Digite o nome da pessoa novamente, pois já existe em nossa base de dados!")
        cadastrarContato()
        
    }
    
    print("Digite sua idade:")
    novoContato.idade = Int(readLine() ?? "0") ?? 0
    
    print("Digite o telefone:")
    novoContato.telefone = readLine() ?? ""
    
    print("Digite o email:")
    novoContato.email = readLine() ?? ""
    
    novoContato.id = listaRegistros.count + 1
    
    listaRegistros.append(novoContato)
    
    print("Contato cadastrado com sucesso!")
}


//funcao para listar
func listarContatos(){
    
    if listaRegistros.isEmpty{
        print()
        print("---------------------------------")
        print("Nao ha contatos cadastrados!")
        print("---------------------------------")
        print()
        
    }else{
        for contato in listaRegistros{
            print("---------------------------------")
            print("       LISTA DE CONTATOS         ")
            print("---------------------------------")
            print("ID: \(contato.id)")
            print("Nome: \(contato.nome)")
            print("Idade: \(contato.idade)")
            print("Telefone: \(contato.telefone)")
            print("Email: \(contato.email)")
            print("---------------------------------")
        }
        
    }
    
}

//funcao para remover
func removerContato(){
    print("---------------------------------")
    print("       REMOVER CONTATO         ")
    print("---------------------------------")
    
    if listaRegistros.isEmpty{
        print()
        print("---------------------------------")
        print("Nao ha contatos cadastrados!")
        print("---------------------------------")
        print()
        
    }else{
        
        
        print("Digite o nome do contato que deseja remover:")
        let nome: String = readLine() ?? ""
        for i in 0...listaRegistros.count{
            
            let registro = listaRegistros[i]
            
            if registro.nome == nome{
                
                if(verificaMesmoNome(nome, listaRegistros) == true){
                    listaRegistros.remove(at: i)
                    print("Contato excluido com sucesso!")
                    break
                }else {
                    print("Nao existe esse nome na base de dados!")
                    
                }
            }
        }
    }
}

func editarContato(){
    print("---------------------------------")
    print("          EDITAR CONTATO         ")
    print("---------------------------------")
    
    if !listaRegistros.isEmpty{
        
        print("Digite o nome do contato que deseja editar: ")
        let nomeEditado: String = readLine() ?? ""
        
        for i in 0..<listaRegistros.count{
            
            let registro = listaRegistros[i]
            
            if registro.nome == nomeEditado{
                print("Digite o novo nome: ")
                let novoNome: String = readLine() ?? ""
                
                if(verificaMesmoNome(novoNome, listaRegistros) == false){
                    listaRegistros[i].nome = novoNome
                    
                    print("Digite a nova idade: ")
                    let novaIdade: Int = Int(readLine() ?? "") ?? 0
                    listaRegistros[i].idade = novaIdade
                    
                    print("Digite o novo telefone: ")
                    let novaTelefone: String = readLine() ?? ""
                    listaRegistros[i].telefone = novaTelefone
                    
                    print("Digite o novo e-mail: ")
                    let novaEmail: String = readLine() ?? ""
                    listaRegistros[i].email = novaEmail
                    
                    
                }else {
                    print("Digite o nome da pessoa novamente, pois já existe em nossa base de dados!")
                    editarContato()
                }
            }
            
        }
    }else{
        print()
        print("---------------------------------")
        print("Nao ha contatos cadastrados!")
        print("---------------------------------")
        print()
    }
}

func verificaMesmoNome(_ nome: String, _ lista: [Contato]) -> Bool{
    for registro in listaRegistros{
        if registro.nome == nome{
            return true
        }
    }
    return false
}


















