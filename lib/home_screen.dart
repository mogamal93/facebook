import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          "Facebook",
          style: TextStyle(
            color: Color(0xff1877F2),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const ImageIcon(
              AssetImage("assets/Plus_icon.png"),
              color: Colors.black,
              size: 26,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const ImageIcon(
              AssetImage("assets/Search.png"),
              color: Colors.black,
              size: 26,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const ImageIcon(
              AssetImage("assets/Messenger.png"),
              color: Colors.black,
              size: 26,
            ),
          ),
        ],
      ),

      body: ListView(
        children: [
          //---------------- Top Menu ----------------
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              ImageIcon(AssetImage("assets/Home.png"), size: 28),
              ImageIcon(AssetImage("assets/Reels.png"), size: 28),
              ImageIcon(AssetImage("assets/Store.png"), size: 28),
              ImageIcon(AssetImage("assets/Profile_icon.png"), size: 28),
              ImageIcon(AssetImage("assets/Notification.png"), size: 28),
              CircleAvatar(
                radius: 15,
                backgroundImage: AssetImage("assets/profile.png"),
              ),
            ],
          ),

          const Divider(),

          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage("assets/profile_wallPaper.png"),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    "What's in Your Mind?",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
                Image.asset("assets/Photos.png", width: 28),
              ],
            ),
          ),

          const Divider(),

          //---------------- Stories ----------------
          SizedBox(
            height: 170,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                // أول عنصر بس هو Create Story وشكله مختلف
                CreateStoryItem(
                  backgroundImage: "assets/profile_wallPaper.png",
                ),

                // باقي العناصر عرض ستوريز عادية
                ViewStoryItem(
                  storyImage: "assets/Story_1.png",
                  profileImage: "assets/Ahmed_profile.png",
                  userName: "Ahmed",
                ),
                ViewStoryItem(
                  storyImage: "assets/Story_2.png",
                  profileImage: "assets/Sara_profile.png",
                  userName: "Sara",
                ),
                ViewStoryItem(
                  storyImage: "assets/Story_3.png",
                  profileImage: "assets/Mo_profile.png",
                  userName: "Mo",
                ),
              ],
            ),
          ),

          const Divider(),

          //---------------- Posts ----------------
          const PostItem(),
          const Divider(),
          const PostItem(),
        ],
      ),
    );
  }
}

// ===================================================================
// عنصر "Create a Story" - شكله مختلف عن باقي الستوريز
// صورة المستخدم + زرار دائري أزرق فيه + فوقها + نص "Create Story" تحت
// ===================================================================
class CreateStoryItem extends StatelessWidget {
  final String backgroundImage;

  const CreateStoryItem({super.key, required this.backgroundImage});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      margin: const EdgeInsets.all(8),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              backgroundImage,
              height: 140,
              width: 110,
              fit: BoxFit.cover,
            ),
          ),

          // شريط أبيض تحت فيه نص "Create Story"
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 30,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                "Create a Story",
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // الزرار الدائري الأزرق بعلامة + في نص الصورة تحت
          Positioned(
            bottom: 22,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xff1877F2),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===================================================================
// عنصر ستوري عادي (عرض ستوري حد تاني)
// ===================================================================
class ViewStoryItem extends StatelessWidget {
  final String storyImage;
  final String profileImage;
  final String userName;

  const ViewStoryItem({
    super.key,
    required this.storyImage,
    required this.profileImage,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      margin: const EdgeInsets.all(8),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              storyImage,
              height: 170,
              width: 110,
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            top: 8,
            left: 8,
            child: CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xff1877F2),
              child: CircleAvatar(
                radius: 14,
                backgroundImage: AssetImage(profileImage),
              ),
            ),
          ),

          Positioned(
            bottom: 8,
            left: 8,
            child: Text(
              userName,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PostItem extends StatelessWidget {
  const PostItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage("assets/Route_profile.png"),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Route",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text("8h", style: TextStyle(color: Colors.grey)),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const ImageIcon(
                    AssetImage("assets/Points.png"),
                    size: 22,
                  ),
                ),
              ],
            ),
          ),

          Image.asset(
            "assets/Route_post.png",
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: const [
                ImageIcon(AssetImage("assets/heart.png"), size: 24),
                SizedBox(width: 18),
                ImageIcon(AssetImage("assets/Chat_Dots.png"), size: 24),
                SizedBox(width: 18),
                ImageIcon(AssetImage("assets/Share.png"), size: 24),
                Spacer(),
                ImageIcon(AssetImage("assets/Bookmark.png"), size: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}