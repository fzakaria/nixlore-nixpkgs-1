From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.33-17070-8b8396b94 -> 0.0.34-17206-9d4ff13c2
Date: Wed, 18 Dec 2024 19:21:44 +0000
Message-ID: <366266.patch.49fe76b7290f@nixpkgs.nixlore.dev>
In-Reply-To: <366266@nixpkgs.nixlore.dev>
References: <366266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366266/commits/49fe76b7290f95eac9238af5a7521dc3d84ad568
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 9158bc16bbef..a74b4b9b0cc2 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -34,10 +34,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "17070-8b8396b94";
-  rpcs3Version = "0.0.33-17070-8b8396b94";
-  rpcs3Revision = "8b8396b9455394486656660c960d420c5b6c446c";
-  rpcs3Hash = "sha256-LUgKUzoBNY4ZemRBsLOjtXxLXHyRkPivtdSSgUGw5h4=";
+  rpcs3GitVersion = "17206-9d4ff13c2";
+  rpcs3Version = "0.0.34-17206-9d4ff13c2";
+  rpcs3Revision = "9d4ff13c2bbcb85d8fa63b479d0f4c28f9472147";
+  rpcs3Hash = "sha256-FZItMeClPxwzwLVH5YPLV7NQZ5kFn6SjdduMI9P2kWQ=";
 
   inherit (qt6Packages)
     qtbase
