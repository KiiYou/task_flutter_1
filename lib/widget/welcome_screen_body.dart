import 'package:flutter/material.dart';
import 'package:task_sec_3/screens/profile_screen.dart';
import 'package:task_sec_3/widget/app_button.dart';
import 'package:task_sec_3/widget/app_text_field.dart';

class WelcomeScreenBody extends StatefulWidget {
  const WelcomeScreenBody({super.key});

  @override
  State<WelcomeScreenBody> createState() => _WelcomeScreenBodyState();
}

class _WelcomeScreenBodyState extends State<WelcomeScreenBody> {
  late TextEditingController nameController;
  late TextEditingController specialityController;
  late TextEditingController descriptionController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController = TextEditingController();
    specialityController = TextEditingController();
    descriptionController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          autovalidateMode: autoValidateMode,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 24,
            children: [
              SizedBox(height: 150),
              CustomTextField(labelText: 'Name', controller: nameController),
              CustomTextField(
                labelText: 'Speciality',
                controller: specialityController,
              ),
              CustomTextField(
                labelText: 'Description',
                controller: descriptionController,
              ),
              SizedBox(height: 20),
              CustomElevatedButton(
                text: 'Submit',
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfileScreen(),
                        settings: RouteSettings(
                          arguments: [
                            nameController.text,
                            specialityController.text,
                            descriptionController.text,
                          ],
                        ),
                      ),
                    );
                  }
                  {
                    autoValidateMode = AutovalidateMode.always;
                    setState(() {});
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
