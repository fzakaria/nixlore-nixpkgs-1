From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpprobe: 0.12.13 -> 0.13.0
Date: Sat, 12 Dec 2026 06:43:43 +0000
Message-ID: <601181.patch.afa8dc15edb4@nixpkgs.nixlore.dev>
In-Reply-To: <601181@nixpkgs.nixlore.dev>
References: <601181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601181/commits/afa8dc15edb49f224b61f3a765aec01dc3b6716f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpprobe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wpprobe/package.nix b/pkgs/by-name/wp/wpprobe/package.nix
index 1cf48cb8f676..f224d9e71696 100644
--- a/pkgs/by-name/wp/wpprobe/package.nix
+++ b/pkgs/by-name/wp/wpprobe/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "wpprobe";
-  version = "0.12.13";
+  version = "0.13.0";
 
   __darwinAllowLocalNetworking = true;
 
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "Chocapikk";
     repo = "wpprobe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9ug+naCJLZHOXEY62MZqqd2R4LaVVki4jM8ETeV72Tg=";
+    hash = "sha256-AK45IYwIGn5160qS5fIsgTq/pkTfXnmRc+ysPVmAtVc=";
   };
 
   vendorHash = "sha256-0l7n6u2iODxoVR1fIMyUBaQj7cYk0Q5VnXUePaqOHXc=";
