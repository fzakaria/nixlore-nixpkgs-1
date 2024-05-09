From: "admercs" <adam.michael.erickson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/79] updated README
Date: Thu, 09 May 2024 22:30:57 +0000
Message-ID: <310445.patch.fe69c012415b@nixpkgs.nixlore.dev>
In-Reply-To: <310445@nixpkgs.nixlore.dev>
References: <310445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310445/commits/fe69c012415b33a8e4eb507c6a0af40364259a17
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/README.md b/README.md
index b5bf8a28a445..5f1feca8ab3e 100644
--- a/README.md
+++ b/README.md
@@ -104,7 +104,8 @@ but have run across some challenges along the way:
    for microcontrollers. Because of this, ArduPilot- and PX4-based systems still must rely
    on separate Linux companion computers for the heavy lifting. *This is not the way*.
 5. [ROS-O](https://github.com/ros-o/ros-o/), or `ROS One`, aims to make it easier to deploy
-   ROS. This is not an operating system and it is limited to ROS.
+   `ROS` by providing patches for popular operating systems and package managers. `ROS-O` is
+   not an operating system and is limited to ROS deployment, making it a piecemeal solution.
 6. [Debian](https://www.debian.org/) 12 ("bookworm") is our favorite release to date, but it
    remains a traditional Linux OS poorly suited to our use case.
 7. While [Ubuntu](https://ubuntu.com/robotics/) is the most popular Linux OS, and Ubuntu Core
