From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micro: 2.0.13 -> 2.0.14
Date: Wed, 28 Aug 2024 01:29:35 +0000
Message-ID: <337832.patch.fe0150f2177e@nixpkgs.nixlore.dev>
In-Reply-To: <337832@nixpkgs.nixlore.dev>
References: <337832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337832/commits/fe0150f2177e3ebff236af82bb1b217ac880f05d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
index 228c17c4206e..04755a16aaf9 100644
--- a/pkgs/by-name/mi/micro/package.nix
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -27,13 +27,13 @@
 let
   self = buildGoModule {
     pname = "micro";
-    version = "2.0.13";
+    version = "2.0.14";
 
     src = fetchFromGitHub {
       owner = "zyedidia";
       repo = "micro";
       rev = "v${self.version}";
-      hash = "sha256-fe+7RkUwCveBk14bYzg5uLGOqTVVJsrqixBQhCS79hY=";
+      hash = "sha256-avLVl6mn0xKgIy0BNnPZ8ypQhn8Ivj7gTgWbebDSjt0=";
     };
 
     vendorHash = "sha256-ePhObvm3m/nT+7IyT0W6K+y+9UNkfd2kYjle2ffAd9Y=";
