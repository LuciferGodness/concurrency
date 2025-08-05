import Foundation
import Dispatch

//DispatchQueue.global().async {
//    print("Task A")
//    DispatchQueue.main.async {
//        print("Task B") // затем добавляется это, поэтому таска с выполнится первее
//    }
//}
//
//DispatchQueue.main.async {
//    print("Task C") // в первую очередь добавляется вот это
//}
//
//DispatchQueue.global().async {
//    print("Task D")
//}

// код быстро проходит по основным
// затем начинает заходить внутрь

//DispatchQueue.global().async { // 1
//    print("Global Task 1") // 2
//    DispatchQueue.main.sync {
//        print("Main Task 1") // 4
//    }
//    print("Global Task 2") // 5
//}
//
//DispatchQueue.main.async { // 1
//    print("Main Task 2") // 3
//}
//
//DispatchQueue.global().async { // 1
//    print("Global Task 3") // 2
//}


//DispatchQueue.global().async {
//    print("Global Task A") // 1
//    DispatchQueue.main.async {
//        print("Main Task A") // добавляется в очередь 2
//    }
//}
//
//DispatchQueue.main.async {
//    print("Main Task B") // добавляется в очередь 1
//}
//
//DispatchQueue.global().async {
//    print("Global Task B") // 1
//}


//let serialQueue1 = DispatchQueue(label: "com.example.serialQueue1")
//let serialQueue2 = DispatchQueue(label: "com.example.serialQueue2")
//
//serialQueue1.async { // добавляется в первую очередь
//    print("Task Alpha")
//    serialQueue2.async {
//        print("Task Beta") // добавляется во вторую очередь и она выполняется поэтому сразу
//    }
//    print("Task Gamma")
//}
//
//serialQueue1.async { // добавляется в первую очередь
//    print("Task Delta")
//}


//print("Start") // 1
//
//DispatchQueue.global().async {
//    print("Level 1 - Global Async") // 3
//    
//    DispatchQueue.main.sync {
//        print("Level 2 - Main Sync") // 4
//        
//        DispatchQueue.global().async { // переход на другую очередь, где запускается асинхронно, поэтому главная не ждет и заканчивается
//            print("Level 3 - Global Async") // 5, 6
//            
//            DispatchQueue.main.sync {
//                print("Level 4 - Main Sync") // 7
//            }
//        }
//    }
//    
//    print("End of Level 1 - Global Async") // 5, 6
//}
//
//print("End") // 2


//func deferTest() -> String {
//    var currentString = ""
//    
//    currentString += "A" // 1
//    
//    defer {
//        currentString += "B"
//    }
//    
//    if true {
//        defer {
//            currentString += "C" // 4
//        }
//        
//        defer {
//            currentString += "D" // 3
//        }
//        
//        currentString += "E"  // 2
//    } // выходим из области видимости if, поэтому defer сработает
//
//    currentString += "F" // 5
//    
//    defer {
//        currentString += "G"
//    }
//    
//    return currentString
//}
//
//print(deferTest()) //AEDCF (defer работает в обратном порядке)


//func nilDictionaryTest() {
//    var dictWithNil: [String: Int?] = [
//        "one": 1,
//        "two": 2,
//        "none": nil // изначально засчитывается как значение
//    ]
//    
//    print(dictWithNil.count) // 3
//    
//    dictWithNil["two"] = nil // приравнивание к nil расценивется как удаление из словаря
//    dictWithNil["none"] = nil // nil как значение можно добавить только как .some(nil)
//    
//    print(dictWithNil.count) // 1
//}
//
//print(nilDictionaryTest())


