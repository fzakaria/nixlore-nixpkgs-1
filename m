From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geesefs: 0.41.0 -> 0.41.1
Date: Fri, 07 Jun 2024 14:28:54 +0000
Message-ID: <318020.patch.3defde037d00@nixpkgs.nixlore.dev>
In-Reply-To: <318020@nixpkgs.nixlore.dev>
References: <318020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318020/commits/3defde037d00940998ec525e8b802a8fdcffebb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geesefs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geesefs/package.nix b/pkgs/by-name/ge/geesefs/package.nix
index 5d0277040141..9c23f3234db7 100644
--- a/pkgs/by-name/ge/geesefs/package.nix
+++ b/pkgs/by-name/ge/geesefs/package.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 }:
 
-let version = "0.41.0";
+let version = "0.41.1";
 in buildGoModule {
   pname = "geesefs";
   inherit version;
@@ -13,7 +13,7 @@ in buildGoModule {
     owner = "yandex-cloud";
     repo = "geesefs";
     rev = "v${version}";
-    hash = "sha256-tOioEimL4+xf19sdMwRS8tRmKKxLXmR8DWMEmvRqdJM=";
+    hash = "sha256-4uPq4NUd6upsOxuKAVqay7UTMfiHlCKwVvJed0jdeyc=";
   };
 
   # hashes differ per architecture otherwise.
