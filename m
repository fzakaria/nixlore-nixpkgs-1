From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 1.21.1 -> 1.21.3
Date: Sun, 27 Oct 2024 17:22:37 +0000
Message-ID: <351710.patch.c95f4961df4c@nixpkgs.nixlore.dev>
In-Reply-To: <351710@nixpkgs.nixlore.dev>
References: <351710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351710/commits/c95f4961df4c3811d0749c59d7acd530b213be59
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change log:

  - [1.21.2](https://feedback.minecraft.net/hc/en-us/articles/31261174284557)
  - [1.21.3](https://feedback.minecraft.net/hc/en-us/articles/31289611893645)
---
 pkgs/games/minecraft-servers/versions.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/minecraft-servers/versions.json b/pkgs/games/minecraft-servers/versions.json
index 38a92caeba23..39d57e02cae5 100644
--- a/pkgs/games/minecraft-servers/versions.json
+++ b/pkgs/games/minecraft-servers/versions.json
@@ -1,8 +1,8 @@
 {
   "1.21": {
-    "sha1": "59353fb40c36d304f2035d51e7d6e6baa98dc05c",
-    "url": "https://piston-data.mojang.com/v1/objects/59353fb40c36d304f2035d51e7d6e6baa98dc05c/server.jar",
-    "version": "1.21.1",
+    "sha1": "45810d238246d90e811d896f87b14695b7fb6839",
+    "url": "https://piston-data.mojang.com/v1/objects/45810d238246d90e811d896f87b14695b7fb6839/server.jar",
+    "version": "1.21.3",
     "javaVersion": 21
   },
   "1.20": {
