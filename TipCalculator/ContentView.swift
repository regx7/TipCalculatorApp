import SwiftUI

struct ContentView: View {
    // 1. STATE VARIABLES (The data the user changes)
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 20
    
    // Extra Credit: Currency Selection
    @State private var selectedCurrency = "USD"
    let currencies = ["USD", "EUR", "GBP", "JPY"]
    
    let tipPercentages = [10, 15, 20, 25, 0]
    
    // 2. LOGIC (Calculates the total per person automatically)
    var totalPerPerson: Double {
        let peopleCount = Double(numberOfPeople + 2)
        let tipSelection = Double(tipPercentage)
        
        let tipValue = checkAmount / 100 * tipSelection
        let grandTotal = checkAmount + tipValue
        let amountPerPerson = grandTotal / peopleCount
        
        return amountPerPerson
    }
    
    // Logic for Total Amount (Bill + Tip)
    var grandTotal: Double {
        let tipSelection = Double(tipPercentage)
        let tipValue = checkAmount / 100 * tipSelection
        return checkAmount + tipValue
    }
    
    var body: some View {
        NavigationStack {
            Form {
                // Section 1: Bill Input & Currency (Bonus Feature)
                Section {
                    HStack {
                        // Display the currency symbol based on selection
                        Text(currencySymbol(for: selectedCurrency))
                        TextField("Amount", value: $checkAmount, format: .currency(code: selectedCurrency))
                            .keyboardType(.decimalPad)
                            .focused($amountIsFocused)
                    }
                    
                    Picker("Currency", selection: $selectedCurrency) {
                        ForEach(currencies, id: \.self) {
                            Text($0)
                        }
                    }
                } header: {
                    Text("Bill Amount")
                }
                
                // Section 2: Number of People
                Section {
                    Picker("Number of people", selection: $numberOfPeople) {
                        ForEach(2..<100) {
                            Text("\($0) people")
                        }
                    }
                }
                
                // Section 3: Tip Percentage
                Section {
                    Picker("Tip percentage", selection: $tipPercentage) {
                        ForEach(tipPercentages, id: \.self) {
                            Text($0, format: .percent)
                        }
                    }
                    .pickerStyle(.segmented)
                } header: {
                    Text("How much tip do you want to leave?")
                }
                
                // Section 4: The Results
                Section {
                    HStack {
                        Text("Total Amount:")
                        Spacer()
                        Text(grandTotal, format: .currency(code: selectedCurrency))
                            .foregroundStyle(tipPercentage == 0 ? .red : .primary) // Polish: Red if no tip!
                    }
                    
                    HStack {
                        Text("Amount Per Person:")
                        Spacer()
                        Text(totalPerPerson, format: .currency(code: selectedCurrency))
                            .fontWeight(.bold)
                    }
                } header: {
                    Text("Calculated Results")
                }
            }
            .navigationTitle("Tip Calculator")
            .toolbar {
                if amountIsFocused {
                    Button("Done") {
                        amountIsFocused = false
                    }
                }
            }
        }
    }
    
    // Helper to dismiss keyboard
    @FocusState private var amountIsFocused: Bool
    
    // Helper for currency symbols
    func currencySymbol(for code: String) -> String {
        switch code {
        case "USD": return "$"
        case "EUR": return "€"
        case "GBP": return "£"
        case "JPY": return "¥"
        default: return "$"
        }
    }
}

#Preview {
    ContentView()
}
