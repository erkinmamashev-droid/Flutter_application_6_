import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(NavApp());

class NavApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aura',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5A5D9D),
          primary: const Color(0xFF5A5D9D),
          secondary: const Color(0xFF2DD4BF),
          surface: const Color(0xFFF8FAFC),
        ),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: ZoomPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      home: ProductListPage(),
    );
  }
}

class ProductListPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      'id': 'product_0',
      'title': 'Матча Латте',
      'desc': 'Органическая японская матча высшего грейда с нежным овсяным молоком.',
      'price': '\$8.50',
      'tag': 'NEW',
      'image': 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFAF5FF), Color(0xFFF3E8FF)], 
      'shadowColor': Color(0xFFD8B4FE),
      'fallbackIcon': Icons.local_cafe_rounded,
    },
    {
      'id': 'product_1',
      'title': 'Карамельный Тарт',
      'desc': 'Песочная основа, тягучая домашняя карамель и хлопья розовой гималайской соли.',
      'price': '\$12.99',
      'tag': 'HIT',
      'image': 'https://images.unsplash.com/photo-1612201142855-7873bc1661b4?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFFF7ED), Color(0xFFFFEDD5)],
      'shadowColor': Color(0xFFFDBA74),
      'fallbackIcon': Icons.cake_rounded,
    },
    {
      'id': 'product_2',
      'title': 'Цитрусовый Колд Брю',
      'desc': 'Кофе холодной заварки с добавлением свежевыжатого сока красного грейпфрута.',
      'price': '\$4.50',
      'tag': 'SALE',
      'image': 'https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFF0FDF4), Color(0xFFDCFCE7)],
      'shadowColor': Color(0xFF86EFAC),
      'fallbackIcon': Icons.local_drink_rounded,
    },
    {
      'id': 'product_3',
      'title': 'Ягодный Чизкейк',
      'desc': 'Легкий творожный мусс на миндальной подложке со спелой садовой малиной.',
      'price': '\$14.20',
      'tag': 'NEW',
      'image': 'https://images.unsplash.com/photo-1533134242443-d4fd215305ad?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFFF1F2), Color(0xFFFFE4E6)],
      'shadowColor': Color(0xFFFDA4AF),
      'fallbackIcon': Icons.cake_rounded,
    },
    {
      'id': 'product_4',
      'title': 'Круассан с Миндалем',
      'desc': 'Французская классика из воздушного слоеного теста с густым миндальным кремом.',
      'price': '\$9.80',
      'tag': 'HIT',
      'image': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFFFBEB), Color(0xFFFEF3C7)],
      'shadowColor': Color(0xFFFCD34D),
      'fallbackIcon': Icons.bakery_dining_rounded,
    },
    {
      'id': 'product_5',
      'title': 'Эспрессо Тоник',
      'desc': 'Освежающий дуэт классического эспрессо и горьковатого премиального тоника.',
      'price': '\$6.45',
      'tag': 'SALE',
      'image': 'https://images.unsplash.com/photo-1513530534585-c7b1394c6d51?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFEF2F2), Color(0xFFFEE2E2)],
      'shadowColor': Color(0xFFFCA5A5),
      'fallbackIcon': Icons.local_bar_rounded,
    },
    {
      'id': 'product_6',
      'title': 'Капучино Кокос',
      'desc': 'Ароматный эспрессо собственной обжарки с добавлением нежного кокосового молока.',
      'price': '\$11.10',
      'tag': 'NEW',
      'image': 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFEEF2F6), Color(0xFFE2E8F0)],
      'shadowColor': Color(0xFF94A3B8),
      'fallbackIcon': Icons.coffee_rounded,
    },
    {
      'id': 'product_7',
      'title': 'Апельсиновый Кекс',
      'desc': 'Пряный влажный бисквит с добавлением цедры и легкой цитрусовой глазурью.',
      'price': '\$11.90',
      'tag': 'HIT',
      'image': 'https://images.unsplash.com/photo-1607958996333-41aef7caefaa?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFFF7ED), Color(0xFFFFEDD5)],
      'shadowColor': Color(0xFFFDBA74),
      'fallbackIcon': Icons.cake_rounded,
    },
    {
      'id': 'product_8',
      'title': 'Шоколадный Брауни',
      'desc': 'Тягучий шоколадный десерт с добавлением лесных орехов и шариком мороженого.',
      'price': '\$7.25',
      'tag': 'SALE',
      'image': 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFF0FDF4), Color(0xFFDCFCE7)],
      'shadowColor': Color(0xFF86EFAC),
      'fallbackIcon': Icons.cookie_rounded,
    },
    {
      'id': 'product_9',
      'title': 'Фисташковый Рулет',
      'desc': 'Нежное безе со спелой лесной малиной и кремом на основе отборной фисташки.',
      'price': '\$18.30',
      'tag': 'NEW',
      'image': 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFAF5FF), Color(0xFFF3E8FF)],
      'shadowColor': Color(0xFFD8B4FE),
      'fallbackIcon': Icons.cake_rounded,
    },
    {
      'id': 'product_10',
      'title': 'Банановый Хлеб',
      'desc': 'Ароматный домашний кекс со спелыми бананами, грецкими орехами и ноткой корицы.',
      'price': '\$6.80',
      'tag': 'HIT',
      'image': 'https://images.unsplash.com/photo-1603532648955-039310d9ed75?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFFFBEB), Color(0xFFFEF3C7)],
      'shadowColor': Color(0xFFFCD34D),
      'fallbackIcon': Icons.bakery_dining_rounded,
    },
    {
      'id': 'product_11',
      'title': 'Лимонад Лаванда',
      'desc': 'Освежающий крафтовый лимонад с натуральным сиропом прованской лаванды.',
      'price': '\$5.20',
      'tag': 'NEW',
      'image': 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFAF5FF), Color(0xFFF3E8FF)],
      'shadowColor': Color(0xFFD8B4FE),
      'fallbackIcon': Icons.local_drink_rounded,
    },
    {
      'id': 'product_12',
      'title': 'Малиновый Макарон',
      'desc': 'Легендарное французское пирожное с начинкой из свежей лесной малины.',
      'price': '\$3.50',
      'tag': 'SALE',
      'image': 'https://images.unsplash.com/photo-1569864358642-9d1684040f43?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFEF2F2), Color(0xFFFEE2E2)],
      'shadowColor': Color(0xFFFCA5A5),
      'fallbackIcon': Icons.cookie_rounded,
    },
    {
      'id': 'product_13',
      'title': 'Пекан Синнабон',
      'desc': 'Горячая булочка с ароматной цейлонской корицей и карамелизированным пеканом.',
      'price': '\$8.90',
      'tag': 'HIT',
      'image': 'https://images.unsplash.com/photo-1508737804141-4c3b688e2546?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFFF7ED), Color(0xFFFFEDD5)],
      'shadowColor': Color(0xFFFDBA74),
      'fallbackIcon': Icons.bakery_dining_rounded,
    },
    {
      'id': 'product_14',
      'title': 'Черничный Мусс',
      'desc': 'Воздушный ягодный десерт на основе маскарпоне с дикой таёжной черникой.',
      'price': '\$7.80',
      'tag': 'NEW',
      'image': 'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFF0FDFA), Color(0xFFCCFBF1)],
      'shadowColor': Color(0xFF5EEAD4),
      'fallbackIcon': Icons.icecream_rounded,
    },
    {
      'id': 'product_15',
      'title': 'Айс Латте Солёная Карамель',
      'desc': 'Двойной эспрессо, лед, молоко и фирменный карамельный соус с морской солью.',
      'price': '\$6.90',
      'tag': 'HIT',
      'image': 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFFF7ED), Color(0xFFFFEDD5)],
      'shadowColor': Color(0xFFFDBA74),
      'fallbackIcon': Icons.local_cafe_rounded,
    },
    {
      'id': 'product_16',
      'title': 'Классический Круассан',
      'desc': 'Традиционная французская выпечка на чистом сливочном масле из Нормандии.',
      'price': '\$4.20',
      'tag': 'SALE',
      'image': 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFEF3C7), Color(0xFFFFFBEB)],
      'shadowColor': Color(0xFFFCD34D),
      'fallbackIcon': Icons.bakery_dining_rounded,
    },
    {
      'id': 'product_17',
      'title': 'Горячий Шоколад',
      'desc': 'Густой согревающий напиток из купажа бельгийского темного и молочного шоколада.',
      'price': '\$5.80',
      'tag': 'NEW',
      'image': 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFEEF2F6), Color(0xFFE2E8F0)],
      'shadowColor': Color(0xFF94A3B8),
      'fallbackIcon': Icons.coffee_rounded,
    },
    {
      'id': 'product_18',
      'title': 'Мятное Какао',
      'desc': 'Нежное какао с добавлением натурального экстракта перечной мяты и маршмеллоу.',
      'price': '\$6.10',
      'tag': 'SALE',
      'image': 'https://images.unsplash.com/photo-1511920170033-f8396924c348?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFEF2F2), Color(0xFFFEE2E2)],
      'shadowColor': Color(0xFFFCA5A5),
      'fallbackIcon': Icons.local_cafe_rounded,
    },
    {
      'id': 'product_19',
      'title': 'Вафля с Ягодами',
      'desc': 'Хрустящая бельгийская вафля со взбитыми сливками и ассорти из свежих сезонных ягод.',
      'price': '\$11.50',
      'tag': 'NEW',
      'image': 'https://images.unsplash.com/photo-1504754524776-8f4f37790ca0?auto=format&fit=crop&w=600&q=80',
      'bgColors': [Color(0xFFFAF5FF), Color(0xFFF3E8FF)],
      'shadowColor': Color(0xFFD8B4FE),
      'fallbackIcon': Icons.cake_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFF8FAFC), Color(0xFFFFFFFF)],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [Color(0xFF4F46E5), Color(0xFF2DD4BF)],
                              ).createShader(bounds),
                              child: const Text(
                                'AURA',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 40,
                                  color: Colors.white,
                                  letterSpacing: -1.0,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.auto_awesome, 
                              color: Color(0xFF2DD4BF), 
                              size: 22
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF5A5D9D).withOpacity(0.08),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'SPECIALTY COFFEE & DESSERTS',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 10,
                              color: Color(0xFF5A5D9D),
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.67,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = products[index];
                        final bool isHit = item['tag'] == 'HIT';
                        final bool isNew = item['tag'] == 'NEW';
                        
                        final List<Color> bgColors = item['bgColors'];
                        final Color shadowColor = item['shadowColor'];
                        final IconData fallbackIcon = item['fallbackIcon'];

                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: bgColors,
                            ),
                            borderRadius: BorderRadius.circular(24), 
                            boxShadow: [
                              BoxShadow(
                                color: shadowColor.withOpacity(0.15),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ProductDetailPage(
                                        id: item['id']!,
                                        title: item['title']!,
                                        desc: item['desc']!,
                                        price: item['price']!,
                                        imageUrl: item['image']!,
                                        bgColors: bgColors,
                                        fallbackIcon: fallbackIcon,
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Expanded(
                                      flex: 5,
                                      child: Hero(
                                        tag: item['id']!,
                                        child: Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            Image.network(
                                              item['image']!,
                                              fit: BoxFit.cover,
                                              loadingBuilder: (context, child, loadingProgress) {
                                                if (loadingProgress == null) return child;
                                                return Container(
                                                  color: Colors.black.withOpacity(0.03),
                                                  child: const Center(
                                                    child: CupertinoActivityIndicator(),
                                                  ),
                                                );
                                              },
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: bgColors.last,
                                                  child: Center(
                                                    child: Icon(
                                                      fallbackIcon,
                                                      size: 42,
                                                      color: shadowColor,
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                            Positioned(
                                              top: 10,
                                              left: 10,
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 10, vertical: 5),
                                                decoration: BoxDecoration(
                                                  color: isHit 
                                                      ? const Color(0xFFD97706).withOpacity(0.9)
                                                      : (isNew 
                                                          ? const Color(0xFF4F46E5).withOpacity(0.9) 
                                                          : const Color(0xFFDC2626).withOpacity(0.9)),
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Text(
                                                  item['tag']!,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 9,
                                                    fontWeight: FontWeight.w900,
                                                    letterSpacing: 0.8,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 4,
                                      child: Padding(
                                        padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  item['title']!,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w800,
                                                    fontSize: 15,
                                                    color: Color(0xFF1E293B),
                                                    letterSpacing: -0.4,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  item['desc']!,
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 10.5,
                                                    color: Color(0xFF475569),
                                                    height: 1.3,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  item['price']!,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.w900,
                                                    fontSize: 16,
                                                    color: Color(0xFF1E293B),
                                                  ),
                                                ),
                                                Container(
                                                  padding: const EdgeInsets.all(6),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white.withOpacity(0.7),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: const Icon(
                                                    Icons.add_rounded,
                                                    size: 16,
                                                    color: Color(0xFF1E293B),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: products.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetailPage extends StatefulWidget {
  final String id;
  final String title;
  final String desc;
  final String price;
  final String imageUrl;
  final List<Color> bgColors;
  final IconData fallbackIcon;

  ProductDetailPage({
    required this.id,
    required this.title,
    required this.desc,
    required this.price,
    required this.imageUrl,
    required this.bgColors,
    required this.fallbackIcon,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _quantity = 1;

  void _increment() {
    if (_quantity < 3) {
      setState(() {
        _quantity++;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Максимально можно заказать 3 единицы товара'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  void _decrement() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 360,
            elevation: 0,
            stretch: true,
            pinned: true,
            backgroundColor: Colors.white,
            leading: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: IconButton.filledTonal(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Hero(
                tag: widget.id,
                child: Image.network(
                  widget.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: widget.bgColors.last,
                      child: Center(
                        child: Icon(
                          widget.fallbackIcon,
                          size: 72,
                          color: widget.bgColors.first,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    widget.bgColors.first.withOpacity(0.3), 
                  ],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.title,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF0F172A),
                              letterSpacing: -0.8,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          widget.price,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Категория: Спешелти & Кофе',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.secondary,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Divider(color: Color(0xFFE2E8F0), thickness: 1),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Количество:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: _decrement,
                                icon: const Icon(Icons.remove_rounded, size: 20),
                                color: _quantity > 1 ? theme.colorScheme.primary : Colors.grey,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 14.0),
                                child: Text(
                                  '$_quantity',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: _increment,
                                icon: const Icon(Icons.add_rounded, size: 20),
                                color: _quantity < 3 ? theme.colorScheme.primary : Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(color: Color(0xFFE2E8F0), thickness: 1),
                    const SizedBox(height: 20),
                    const Text(
                      'Описание продукта',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.desc,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Color(0xFF475569),
                        height: 1.7,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(height: 40),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OrderPage(
                                productTitle: widget.title,
                                price: widget.price,
                                quantity: _quantity,
                                bgColors: widget.bgColors,
                              ),
                            ),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.shopping_bag_outlined, size: 22),
                            SizedBox(width: 12),
                            Text(
                              'Перейти к покупке',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class OrderPage extends StatefulWidget {
  final String productTitle;
  final String price;
  final int quantity;
  final List<Color> bgColors;

  OrderPage({
    required this.productTitle,
    required this.price,
    required this.quantity,
    required this.bgColors,
  });

  @override
  _OrderPageState createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  String _selectedPayment = 'Банковская карта';

  String _calculateTotalPrice() {
    final cleanPrice = widget.price.replaceAll('\$', '').trim();
    final parsedPrice = double.tryParse(cleanPrice) ?? 0.0;
    final total = parsedPrice * widget.quantity;
    return '\$${total.toStringAsFixed(2)}';
  }

  void _showTopNotification(BuildContext context, String message) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 16,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF10B981).withOpacity(0.35),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 3), () {
      overlayEntry.remove();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Оформление заказа',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              widget.bgColors.first.withOpacity(0.2), 
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: widget.bgColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ваш выбор',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF5A5D9D),
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.productTitle,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${widget.quantity} шт. × ${widget.price}',
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xFF475569),
                          ),
                        ),
                        Text(
                          _calculateTotalPrice(),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Способ оплаты',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 16),
              RadioListTile<String>(
                title: const Text('Банковская карта', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF1E293B))),
                secondary: const Icon(Icons.credit_card_rounded),
                value: 'Банковская карта',
                groupValue: _selectedPayment,
                activeColor: theme.colorScheme.primary,
                onChanged: (value) => setState(() => _selectedPayment = value!),
              ),
              RadioListTile<String>(
                title: const Text('Электронный кошелёк', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF1E293B))),
                secondary: const Icon(Icons.account_balance_wallet_rounded),
                value: 'Электронный кошелёк',
                groupValue: _selectedPayment,
                activeColor: theme.colorScheme.primary,
                onChanged: (value) => setState(() => _selectedPayment = value!),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  onPressed: () {
                    _showTopNotification(
                      context,
                      'Успешно! Заказ на сумму ${_calculateTotalPrice()} оформлен через $_selectedPayment.',
                    );
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text(
                    'Оплатить заказ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}