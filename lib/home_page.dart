import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Widget buildItem({
    double heigth = 200,
    double? width,
    Color color = Colors.orange,
    Widget? child,
    BoxShape? shape,
  }) {
    return Container(
      height: heigth,
      width: width ?? MediaQuery.of(context).size.width - 40,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        shape: shape ?? BoxShape.rectangle,
        gradient: LinearGradient(colors: [color, color.withOpacity(0.5)]),
      ),
      child: child ?? const Text(""),
    );
  }

  Widget columnOverSized() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        buildItem(),
        buildItem(color: Colors.red),
        buildItem(color: Colors.green),
        buildItem(color: Colors.blue),
        buildItem(color: Colors.pink),
      ],
    );
  }

  ListView verticalListView() {
    return ListView(
      children: [
        buildItem(),
        buildItem(color: Colors.red),
        buildItem(color: Colors.green),
        buildItem(color: Colors.blue),
        buildItem(color: Colors.pink),
      ],
    );
  }

  Row rowOverSized() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        buildItem(color: Colors.green, width: 200, shape: BoxShape.circle),
        buildItem(color: Colors.blue, width: 200, shape: BoxShape.circle),
        buildItem(color: Colors.pink, width: 200, shape: BoxShape.circle),
        buildItem(width: 200, shape: BoxShape.circle),
        buildItem(color: Colors.red, width: 200, shape: BoxShape.circle),
      ],
    );
  }

  ListView horizontalListViewFullPage() {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        buildItem(color: Colors.green, width: 200),
        buildItem(color: Colors.blue, width: 200),
        buildItem(color: Colors.pink, width: 200),
        buildItem(width: 200),
        buildItem(color: Colors.red, width: 200),
      ],
    );
  }

  Widget horizontalListViewSized() {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          buildItem(color: Colors.green, width: 200, shape: BoxShape.circle),
          buildItem(color: Colors.blue, width: 200, shape: BoxShape.circle),
          buildItem(color: Colors.pink, width: 200, shape: BoxShape.circle),
          buildItem(width: 200, shape: BoxShape.circle),
          buildItem(color: Colors.red, width: 200, shape: BoxShape.circle),
        ],
      ),
    );
  }

  Column horizontalAndVerticalListViewsCombinedInSamePage() {
    return Column(
      children: [
        horizontalListViewSized(),
        // Utilisation d'un Expanded,
        // S'etend sur tout l'espace restante
        Expanded(
          child: Container(
            // Conatainer colorié pour faire apparaitre la taille
            color: const Color(0xFF333230),
            child: verticalListView(),
          ), // Container
        ), // Expanded
      ],
    ); // Column
  }

  Column horizontalAndVerticalListViewsCombinedInSamePage2() {
    return Column(
      children: [
        Expanded(child: horizontalListViewSized()),
        // Utilisation d'un container ou SizedBox
        // Avec une hauteur définie
        Container(
          height: MediaQuery.of(context).size.height / 2,
          color: const Color(0xFF333230),
          child: verticalListView(),
        ), // Container
      ],
    ); // Column
  }

  Widget builderListView(int nombre) {
    return ListView.builder(
      itemCount: nombre, // nombre d'elements
      itemBuilder: (context, index) {
        return ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.blue,
            child: Icon(Icons.person, color: Colors.white),
          ),
          title: Text("Titre $index"),
          subtitle: Text("Sous titre $index"),
          trailing: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_forward),
          ),
        );
      },
    );
  }

  Widget separatedBuilderListView(int nombre) {
    return ListView.separated(
      itemCount: nombre, // nombre d'elements
      itemBuilder: (context, index) {
        return ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.blue,
            child: Icon(Icons.person, color: Colors.white),
          ),
          title: Text("Titre $index"),
          subtitle: Text("Sous titre $index"),
          trailing: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_forward_ios),
          ),
        );
      },
      // contruction du separateur avec Divider()
      separatorBuilder: (context, index) =>
          Divider(thickness: 3, color: Colors.grey.shade300),
    );
  }

  ListTile buildListTile(int index) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.person, color: Colors.grey),
      ), // CircleAvatar
      title: Text(
        "Titre $index",
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ), // TextStyle
      subtitle: Text(
        "Sous titre $index",
        style: const TextStyle(
          color: Colors.white54,
          fontWeight: FontWeight.w500,
        ),
      ), // Text
      trailing: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
      ), // IconButton
    ); // ListTile
  }

  Widget builderListViewWithCards(int nombre) {
    return ListView.builder(
      itemCount: nombre,
      itemBuilder: (context, index) {
        // Recupere une des 17 couleurs primaires de Material Design
        var color = Colors.primaries[(index % Colors.primaries.length)][200];
        // Utilisation de Card qui entoure la ListTile
        return Container(
          height: 200,
          // Le Card prend la taille du Widget parent donc controle de la taille
          child: Card(
            elevation: 5, // taille de l'ombre portée
            color: color, // couleur de fond de la carte
            margin: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ), // Les marges du Card
            child: buildListTile(index),
          ), // Card
        ); // Container
      },
    ); // ListView.builder
  }

  Widget builderListViewWithCardsHorizontal(int nombre) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: nombre,
        itemBuilder: (context, index) {
          var color = Colors.primaries[(index % Colors.primaries.length)][200];
          return Container(
            width: 250, // largeur fixe car on est en horizontal
            child: Card(
              elevation: 5,
              color: color,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: buildListTile(index),
            ), // Card
          ); // Container
        },
      ), // ListView.builder
    ); // SizedBox
  }

Widget gridViewBuilder() {
  return Container(
    margin: const EdgeInsets.all(20),
    child: GridView.builder(
      itemCount: 30,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: NetworkImage(
                "https://picsum.photos/seed/$index/300/300",
              ), // NetworkImage
              fit: BoxFit.cover,
            ), // DecorationImage
          ), // BoxDecoration
          margin: const EdgeInsets.all(10),
        ); // Container
      },
    ), // GridView.builder
  ); // Container
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Example de Gridview Builder"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: gridViewBuilder(),
    );
  }
}
