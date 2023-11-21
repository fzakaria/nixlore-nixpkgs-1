From: "deadendpl" <123810408+deadendpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] FIxed maintainer-list.nix
Date: Tue, 21 Nov 2023 17:30:36 +0000
Message-ID: <269005.patch.6736e7e08805@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005/commits/6736e7e088055ee2974248dee88659daf5259a95
X-GitHub-Login: deadendpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0e23f28a5526..f1f24f1c0396 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4207,6 +4207,12 @@
     githubId = 130508846;
     name = "Elliot Cameron";
   };
+  deadendpl = {
+    name = "Oliwier Czerwiński";
+    email = "oliwier.czerwi@proton.me";
+    github = "deadendpl";
+    githubId = 123810408;
+  };
   dearrude = {
     name = "Ebrahim Nejati";
     email = "dearrude@tfwno.gf";
@@ -4222,12 +4228,6 @@
     github = "DeclanRixon";
     githubId = 57464835;
   };
-  deadendpl = {
-    name = "Oliwier Czerwiński";
-    email = "oliwier.czerwi@proton.me";
-    github = "deadendpl";
-    githubId = 123810408;
-  };
   deejayem = {
     email = "nixpkgs.bu5hq@simplelogin.com";
     github = "deejayem";
