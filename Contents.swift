import UIKit

// 1.

class Rectangle {
    var width: Double
    var height: Double
    
    init(width: Double, height: Double) {
        self.width = width
        self.height = height
    }
    
    func area() -> Double {
        return width * height
    }
}

let rectangle1 = Rectangle(width: 4.0, height: 15.0)
let rectangle2 = Rectangle(width: 8.0, height: 7.0)
let rectangle3 = Rectangle(width: 9.0, height: 2.0)

print("Square of the first rectangle: \(rectangle1.area())")
print("Square of the second rectangle: \(rectangle2.area())")
print("Square of the third rectangle: \(rectangle3.area())")

// 2.
print("result divider -----------------------------------------------------------------------------")

class Book {
    var title: String
    var author: String
    var publicationYear: Int
    
    init(title: String, author: String, publicationYear: Int) {
        self.title = title
        self.author = author
        self.publicationYear = publicationYear
    }
    
    func printBookInfo() {
        print("Title: \(title), Author: \(author), Publication year: \(publicationYear)")
    }
}

let book1 = Book(title: "title1", author: "author1", publicationYear: 1962)
let book2 = Book(title: "title2", author: "author2", publicationYear: 1940)
let book3 = Book(title: "title3", author: "author3", publicationYear: 1880)

book1.printBookInfo()
book2.printBookInfo()
book3.printBookInfo()

// 3.
print("result divider -----------------------------------------------------------------------------")


class Car {
    var carBrand: String
    var model: String
    var year: Int
    
    init(carBrand: String, model: String, year: Int) {
        self.carBrand = carBrand
        self.model = model
        self.year = year
    }
    
    func printICarnfo() {
        print("CarBrand: \(carBrand), Model: \(model), Year: \(year)")
    }
}

let car1 = Car(carBrand: "Hyundai", model: "Creta", year: 2021)
let car2 = Car(carBrand: "KIA", model: "Sorento", year: 2024)
let car3 = Car(carBrand: "Ford", model: "Mustang", year: 2021)

car1.printICarnfo()
car2.printICarnfo()
car3.printICarnfo()

// 4.
print("result divider -----------------------------------------------------------------------------")


class Student {
    var name: String
    var age: Int
    var averageGrade: Double
    
    init(name: String, age: Int, averageGrade: Double) {
        self.name = name
        self.age = age
        self.averageGrade = averageGrade
    }
    
    func isExcellentStudent() -> Bool {
        return averageGrade > 4.5
    }
    
    func printStudentInfo() {
        let status = isExcellentStudent() ? "Excellent" : "Not Excellent"
        print("Name: \(name), Age: \(age), AverageGrade: \(averageGrade) - \(status)")
    }
}

let student1 = Student(name: "Student1", age: 21, averageGrade: 4.8)
let student2 = Student(name: "Student2", age: 18, averageGrade: 4.2)
let student3 = Student(name: "Student3", age: 23, averageGrade: 4.6)

student1.printStudentInfo()
student2.printStudentInfo()
student3.printStudentInfo()

// 5.
print("result divider -----------------------------------------------------------------------------")


class BankAccount {
    var accountNumber: String
    var balance: Double
    
    init(accountNumber: String, initialBalance: Double) {
        self.accountNumber = accountNumber
        self.balance = initialBalance
    }
    
    func deposit(amount: Double) {
        balance += amount
        print("\(amount) was deposited into the account \(accountNumber). Current balance: \(balance)")
    }
    
    func withdraw(amount: Double) {
        if amount <= balance {
            balance -= amount
            print("\(amount) was withdrawn from \(accountNumber) account. Current balance: \(balance)")
        } else {
            print("Insufficient funds on account \(accountNumber). Current balance: \(balance)")
        }
    }
}

let myBankAccount = BankAccount(accountNumber: "123456789", initialBalance: 1000.0)

myBankAccount.deposit(amount: 800.0)
myBankAccount.withdraw(amount: 500.0)
myBankAccount.withdraw(amount: 12000.0)

// MARK: - Инкапсуляция:
// 1.
print("result divider -----------------------------------------------------------------------------")


class BankAccount2 {
    private var balance: Double
    let accountNumber: String
    
    init(accountNumber: String, initialBalance: Double) {
        self.accountNumber = accountNumber
        self.balance = initialBalance
    }
    
    func deposit(amount: Double) {
        balance += amount
        print("\(amount) was deposited into the account \(accountNumber). Current balance: \(balance)")
    }
    
    func withdraw(amount: Double) {
        if amount <= balance {
            balance -= amount
            print("\(amount) was withdrawn from \(accountNumber) account. Current balance: \(balance)")
        } else {
            print("Insufficient funds on account \(accountNumber). Current balance: \(balance)")
        }
    }
    
    func getBalance() -> Double {
        return balance
    }
}

let myAccount = BankAccount2(accountNumber: "123456789", initialBalance: 1000.0)

myAccount.deposit(amount: 200.0)
myAccount.withdraw(amount: 100.0)
myAccount.withdraw(amount: 1700.0)

// 2.
print("result divider -----------------------------------------------------------------------------")


class Student2 {
    private var name: String
    private var age: Int
    private var averageGrade: Double
    
    init(name: String, age: Int, averageGrade: Double) {
            self.name = name
            self.age = age
            self.averageGrade = 0.0
            self.setAverageGrade(averageGrade)
        }
    
    func setName(_ name: String) {
        self.name = name
    }
    
    func getName() -> String {
        return name
    }
    
    func setAge(_ age: Int) {
        self.age = age
    }
    
    func getAge() -> Int {
        return age
    }
    
    func setAverageGrade(_ grade: Double) {
        if grade >= 0.0 && grade <= 5.0 {
            self.averageGrade = grade
        } else {
            print("Error: The average grade should be between 0 and 5.")
        }
    }
    
    func getAverageGrade() -> Double {
        return averageGrade
    }
}

let student = Student2(name: "John", age: 27, averageGrade: 4.3)

print("students name: \(student.getName())")
print("students age: \(student.getAge())")
print("students averageGrade: \(student.getAverageGrade())")

student.setAverageGrade(6.0)

student.setAverageGrade(4.5)
print("updated averageGrade: \(student.getAverageGrade())")

// 3.
print("result divider -----------------------------------------------------------------------------")

class Phone {
    private var phoneNumber: String
    
    init(phoneNumber: String) {
        if Phone.isValidPhoneNumber(phoneNumber) {
            self.phoneNumber = phoneNumber
        } else {
            print("Error: The phone number must be in the format (XXX) XXX XX XX.")
            self.phoneNumber = ""
        }
    }
    
    func setPhoneNumber(_ phoneNumber: String) {
        if Phone.isValidPhoneNumber(phoneNumber) {
            self.phoneNumber = phoneNumber
        } else {
            print("Error: The phone number must be in the format (XXX) XXX XX XX.")
        }
    }
    
    func getPhoneNumber() -> String {
        return phoneNumber
    }
    
    private static func isValidPhoneNumber(_ phoneNumber: String) -> Bool {
        let phoneNumberRegex = "\\(\\d{3}\\) \\d{3} \\d{2} \\d{2}"
        let phoneNumberTest = NSPredicate(format: "SELF MATCHES %@", phoneNumberRegex)
        return phoneNumberTest.evaluate(with: phoneNumber)
    }
}

let myPhone = Phone(phoneNumber: "(123) 456 78 90")

print("Phone number: \(myPhone.getPhoneNumber())")

myPhone.setPhoneNumber("1234567890")

myPhone.setPhoneNumber("(999) 666 55 44")
print("Updated phone number: \(myPhone.getPhoneNumber())")


// 4.
print("result divider -----------------------------------------------------------------------------")


class Book3 {
    private var title: String
    
    init(title: String) {
        if Book3.isValidTitle(title) {
            self.title = title
        } else {
            print("Error: The book title must be longer than 3 characters.")
            self.title = ""
        }
    }
    
    func setTitle(_ title: String) {
        if Book3.isValidTitle(title) {
            self.title = title
        } else {
            print("Error: The book title must be longer than 3 characters.")
        }
    }
    
    func getTitle() -> String {
        return title
    }
    
    private static func isValidTitle(_ title: String) -> Bool {
        return title.count > 3
    }
}

let myBook = Book3(title: "Test test test")

print("Book title: \(myBook.getTitle())")

myBook.setTitle("qwe")

myBook.setTitle("Test2 test2 test2")
print("Updated book title: \(myBook.getTitle())")

// 5.
print("result divider -----------------------------------------------------------------------------")


class Car2 {
    private var make: String
    private var model: String
    
    private static let validModels: [String: [String]] = [
        "Toyota": ["Rav-4", "Camry", "Land Cruiser"],
        "KIA": ["Sorento", "K5", "Sportage"]
    ]
    
    init(make: String, model: String) {
        self.make = make
        if Car2.isValidModel(make: make, model: model) {
            self.model = model
        } else {
            print("Error: The model \(model) is not valid for the make \(make).")
            self.model = ""
        }
    }
    
    func setMake(_ make: String) {
        self.make = make
        self.model = ""
    }
    
    func getMake() -> String {
        return make
    }
    
    func setModel(_ model: String) {
        if Car2.isValidModel(make: self.make, model: model) {
            self.model = model
        } else {
            print("Error: The model \(model) is not valid for the make \(make).")
        }
    }
    
    func getModel() -> String {
        return model
    }
    
    private static func isValidModel(make: String, model: String) -> Bool {
        guard let validModelsForMake = validModels[make] else {
            return false
        }
        return validModelsForMake.contains(model)
    }
}

let myCar = Car2(make: "Toyota", model: "Rav-4")

print("Car make: \(myCar.getMake())")
print("Car model: \(myCar.getModel())")

myCar.setModel("Focus")

myCar.setModel("Camry")
print("Updated car model: \(myCar.getModel())")

myCar.setMake("KIA")
myCar.setModel("Sorento")
print("Car make after change: \(myCar.getMake())")
print("Car model after change: \(myCar.getModel())")



// MARK: - Наследование:
// 1.
print("result divider -----------------------------------------------------------------------------")


class Shape {
    func calculateArea() -> Double {
        return 0.0
    }
}

class Square: Shape {
    private var side: Double
    
    init(side: Double) {
        self.side = side
    }
    
    override func calculateArea() -> Double {
        return side * side
    }
}

class Rectangle2: Shape {
    private var width: Double
    private var height: Double
    
    init(width: Double, height: Double) {
        self.width = width
        self.height = height
    }
    
    override func calculateArea() -> Double {
        return width * height
    }
}

class Triangle: Shape {
    private var side: Double
    private var height: Double
    
    init(side: Double, height: Double) {
        self.side = side
        self.height = height
    }
    
    override func calculateArea() -> Double {
        return (side * height) / 2
    }
}

let square = Square(side: 4.0)
let rectangle = Rectangle2(width: 5.0, height: 3.0)
let triangle = Triangle(side: 6.0, height: 4.0)

print("square area: \(square.calculateArea())")
print("rectangle area: \(rectangle.calculateArea())")
print("triangle area: \(triangle.calculateArea())")

// 2.
print("result divider -----------------------------------------------------------------------------")


class Vehicle {
    func move() {
        print("The vehicle is moving")
    }
}

class Car3: Vehicle {
    override func move() {
        print("The car is driving on the road")
    }
}

class Bicycle: Vehicle {
    override func move() {
        print("The bicycle moves using pedals")
    }
}

class Motorcycle: Vehicle {
    override func move() {
        print("The motorcycle is moving with the engine")
    }
}


Car3().move()
Bicycle().move()
Motorcycle().move()

// 3.
print("result divider -----------------------------------------------------------------------------")


class Animal {
    func makeSound() {
        print("The animal makes a sound")
    }
}

class Cat: Animal {
    override func makeSound() {
        print("The cat meows: Meow!")
    }
}

class Dog: Animal {
    override func makeSound() {
        print("The dog barks: Woof!")
    }
}

class Lion: Animal {
    override func makeSound() {
        print("The lion roars: Roar!")
    }
}


Cat().makeSound()
Dog().makeSound()
Lion().makeSound()

// 4.
print("result divider -----------------------------------------------------------------------------")


class Fruit {
    func eat() {
        print("The fruit is eaten")
    }
}

class Apple: Fruit {
    override func eat() {
        print("The apple is eaten")
    }
}

class Pear: Fruit {
    override func eat() {
        print("The pear is eaten")
    }
}

class Orange: Fruit {
    override func eat() {
        print("The orange is eaten")
    }
}

Apple().eat()
Pear().eat()
Orange().eat()

// 5.
print("result divider -----------------------------------------------------------------------------")


class Shape2 {
    func draw() {
        print("Drawing a shape")
    }
}

class Circle: Shape2 {
    override func draw() {
        print("Drawing a circle")
    }
}

class Square2: Shape2 {
    override func draw() {
        print("Drawing a square")
    }
}

class Triangle2: Shape2 {
    override func draw() {
        print("Drawing a triangle")
    }
}


Circle().draw()
Square2().draw()
Triangle2().draw()


// MARK: - Сложные задачи:
// 1.
print("result divider -----------------------------------------------------------------------------")


class Book2 {
    let title: String
    let author: String
    
    init(title: String, author: String) {
        self.title = title
        self.author = author
    }
}

class Library {
    private var catalog: [Book2] = []
    
    func addBook(_ book: Book2) {
        catalog.append(book)
    }
    
    func removeBook(byTitle title: String) {
        catalog.removeAll { $0.title == title }
    }
    
    func findBook(byTitle title: String) -> Book2? {
        return catalog.first { $0.title == title }
    }
}

let b1 = Book2(title: "The Great Gatsby", author: "F. Scott Fitzgerald")
let b2 = Book2(title: "To Kill a Mockingbird", author: "Harper Lee")
let b3 = Book2(title: "1984", author: "George Orwell")
let b4 = Book2(title: "Animal Farm", author: "George Orwell")

let library = Library()

library.addBook(b1)
library.addBook(b2)
library.addBook(b3)
library.addBook(b4)

if let foundBook = library.findBook(byTitle: "1984") {
    print("Found book: \(foundBook.title) by \(foundBook.author)")
} else {
    print("Book not found")
}

library.removeBook(byTitle: "Animal Farm")

if let foundBook = library.findBook(byTitle: "Animal Farm") {
    print("Found book: \(foundBook.title) by \(foundBook.author)")
} else {
    print("Book not found")
}

// 2.
print("result divider -----------------------------------------------------------------------------")


enum TaskStatus: String {
    case completed = "Completed"
    case inProgress = "In Progress"
    case notCompleted = "Not Completed"
}

class Task {
    var title: String
    var description: String
    private(set) var status: TaskStatus
    
    init(title: String, description: String, status: TaskStatus) {
        self.title = title
        self.description = description
        self.status = status
    }
    
    func updateStatus(to newStatus: TaskStatus) {
        self.status = newStatus
    }
    
    func displayInfo() {
        print("Title: \(title)")
        print("Description: \(description)")
        print("Status: \(status.rawValue)")
    }
}

let task1 = Task(title: "Finish Homework", description: "Complete the math and science homework.", status: .inProgress)
let task2 = Task(title: "Read Book", description: "Read the first chapter of the new novel.", status: .notCompleted)

print("Task 1 Info:")
task1.displayInfo()

print("Task 2 Info:")
task2.displayInfo()

task1.updateStatus(to: .completed)
task2.updateStatus(to: .inProgress)

print("Updated Task 1 Info:")
task1.displayInfo()

print("Updated Task 2 Info:")
task2.displayInfo()

// 3.
print("result divider -----------------------------------------------------------------------------")


class Product {
    let name: String
    var price: Double
    var quantityInStock: Int
    
    init(name: String, price: Double, quantityInStock: Int) {
        self.name = name
        self.price = price
        self.quantityInStock = quantityInStock
    }
}

class Store {
    private var inventory: [Product] = []
    
    func addProduct(_ product: Product) {
        inventory.append(product)
    }
    
    func removeProduct(byName name: String) {
        inventory.removeAll { $0.name == name }
    }
    
    func findProduct(byName name: String) -> Product? {
        return inventory.first { $0.name == name }
    }
    
    func displayInventory() {
        if inventory.isEmpty {
            print("The inventory is empty.")
        } else {
            for product in inventory {
                print("Product: \(product.name), Price: \(product.price), Quantity: \(product.quantityInStock)")
            }
        }
    }
}

let product1 = Product(name: "Laptop", price: 1600.00, quantityInStock: 5)
let product2 = Product(name: "Smartphone", price: 900.00, quantityInStock: 10)
let product3 = Product(name: "Headphones", price: 350.00, quantityInStock: 20)

let store = Store()

store.addProduct(product1)
store.addProduct(product2)
store.addProduct(product3)

store.displayInventory()

if let foundProduct = store.findProduct(byName: "Smartphone") {
    print("Found product: \(foundProduct.name), Price: \(foundProduct.price), Quantity: \(foundProduct.quantityInStock)")
} else {
    print("Product not found")
}

store.removeProduct(byName: "Headphones")

store.displayInventory()

// 4.
print("result divider -----------------------------------------------------------------------------")

class Account {
    var balance: Double
    
    init(balance: Double = 0.0) {
        self.balance = balance
    }
    
    func deposit(amount: Double) {
        balance += amount
    }
    
    func withdraw(amount: Double) -> Bool {
        if balance >= amount {
            balance -= amount
            return true
        } else {
            print("Insufficient funds!")
            return false
        }
    }
}

class Client {
    let name: String
    var account: Account
    
    init(name: String, initialDeposit: Double) {
        self.name = name
        self.account = Account(balance: initialDeposit)
    }
}

class Bank {
    private var clients: [Client] = []
    
    func openAccount(forClient name: String, withInitialDeposit amount: Double) {
        let newClient = Client(name: name, initialDeposit: amount)
        clients.append(newClient)
        print("Account opened for \(name) with initial deposit of \(amount).")
    }
    
    func closeAccount(forClient name: String) {
        if let index = clients.firstIndex(where: { $0.name == name }) {
            clients.remove(at: index)
            print("Account for \(name) has been closed.")
        } else {
            print("Client \(name) not found.")
        }
    }
    
    private func findClient(byName name: String) -> Client? {
        return clients.first { $0.name == name }
    }
    
    func transfer(from senderName: String, to receiverName: String, amount: Double) {
        guard let sender = findClient(byName: senderName),
              let receiver = findClient(byName: receiverName) else {
            print("One or both clients not found.")
            return
        }
        
        if sender.account.withdraw(amount: amount) {
            receiver.account.deposit(amount: amount)
            print("Transferred \(amount) from \(senderName) to \(receiverName).")
        }
    }
    
    func displayClients() {
        if clients.isEmpty {
            print("No clients in the bank.")
        } else {
            for client in clients {
                print("\(client.name): Balance = \(client.account.balance)")
            }
        }
    }
}

let bank = Bank()

bank.openAccount(forClient: "Alice", withInitialDeposit: 1000.0)
bank.openAccount(forClient: "Bob", withInitialDeposit: 500.0)

print("\nBank Clients and Balances:")
bank.displayClients()

bank.transfer(from: "Alice", to: "Bob", amount: 200.0)

print("\nUpdated Clients and Balances:")
bank.displayClients()

bank.closeAccount(forClient: "Bob")

print("\nClients after Bob's account closure:")
bank.displayClients()

// 5.
print("result divider -----------------------------------------------------------------------------")

class Player {
    let name: String
    var score: Int
    
    init(name: String, score: Int = 0) {
        self.name = name
        self.score = score
    }
}

class Game {
    private var players: [Player] = []
    
    func addPlayer(name: String, score: Int = 0) {
        let newPlayer = Player(name: name, score: score)
        players.append(newPlayer)
        print("Player \(name) added with \(score) points.")
    }
    
    func removePlayer(name: String) {
        if let index = players.firstIndex(where: { $0.name == name }) {
            players.remove(at: index)
            print("Player \(name) removed from the game.")
        } else {
            print("Player \(name) not found.")
        }
    }
    
    func determineWinner() -> Player? {
        var winner: Player? = nil
        
        for player in players {
            if winner == nil || player.score > winner!.score {
                winner = player
            }
        }
        
        return winner
    }
    
    func displayPlayers() {
        if players.isEmpty {
            print("No players in the game.")
        } else {
            for player in players {
                print("\(player.name): \(player.score) points")
            }
        }
    }
}

let game = Game()

game.addPlayer(name: "Alice", score: 50)
game.addPlayer(name: "Bob", score: 70)
game.addPlayer(name: "Charlie", score: 40)

print("\nPlayers in the game:")
game.displayPlayers()

if let winner = game.determineWinner() {
    print("\nThe winner is \(winner.name) with \(winner.score) points!")
} else {
    print("\nNo players in the game to determine a winner.")
}

game.removePlayer(name: "Charlie")

print("\nRemaining players:")
game.displayPlayers()
