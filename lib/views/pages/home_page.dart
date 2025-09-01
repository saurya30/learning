import 'package:flutter/material.dart';
import 'package:learning/data/constants.dart';
import 'package:learning/views/pages/course_page.dart';
import 'package:learning/views/widgets/container_widget.dart';
import 'package:learning/views/widgets/hero_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> list = [
      KValue.keyConcepts,
      KValue.basicLayout,
      KValue.cleanUI,
      KValue.fixBugs,
    ];
    
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            HeroWidget(title: 'Flutter Map',nextPage: CoursePage(),),
            ...List.generate(list.length, (index) {
              return ContainerWidget(
                title: list.elementAt(index),
                description: 'This is my learning app',
              );
            }),
          ],
        ),
      ),
    );
  }
}
