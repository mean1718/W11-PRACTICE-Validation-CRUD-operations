import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";

  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
   //  Quantity state and validation
  String quantityInput = "";

  bool get showQuantityMessage => quantityInput.isNotEmpty;

  bool get isQuantityValid {
    final quantity = int.tryParse(quantityInput);

    return quantity != null && quantity >= 5 && quantity <= 10;
  }

  String get quantityMessageText =>
      isQuantityValid ? "Valid" : "Quantity must be between 5 and 10";

  Color get quantityMessageColor =>
      isQuantityValid ? Colors.green : Colors.red;

  // TODO Task 2.2 : add the selected category state
  GroceryCategory itemCategory = GroceryCategory.fruit;
  
  
  void onCategoryChanged(GroceryCategory? newCategory) {
    if (newCategory == null) return;

    setState(() {
      itemCategory = newCategory;
    });
  }
  

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid {
  return isValueValid && isQuantityValid;
}

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    
    final newGrocery = Grocery(
    name: itenName,
    quantity: int.parse(quantityInput),
    category: itemCategory,
  );

  Navigator.pop<Grocery>(context, newGrocery);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }
    //change name
  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }
  // chnage  quantity
  void onQuantityChanged(String newValue) {
    setState(() {
      quantityInput = newValue;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),

          // name TextField
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message

          // Quantity field (digits only)
          TextField(
             decoration: InputDecoration(
              label: Text("Quantity"),
            ),
            onChanged: onQuantityChanged,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
           
          ),

          // Quantity validation message
          if (showQuantityMessage)
            Text(
              quantityMessageText,
              style: TextStyle(color: quantityMessageColor),
            ),

          // TODO Task 2.2 : add the category DropdownButton

            DropdownButton<GroceryCategory>(
            value: itemCategory,
            isExpanded: true,
            items: [
              for (GroceryCategory category in GroceryCategory.values)
                DropdownMenuItem<GroceryCategory>(
                  value: category,
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        color: category.color,
                      ),
                      const SizedBox(width: 10),
                      Text(category.label),
                    ],
                  ),
                ),
            ],
            onChanged: onCategoryChanged,
          ),

          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(onPressed: onCreate, child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
