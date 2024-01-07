From: "TheDuckWithAMonocle" <theduckwithamonocle@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apple-fonts: init at 1.0.3
Date: Sun, 07 Jan 2024 14:46:09 +0000
Message-ID: <279387.patch.d8566acf2a37@nixpkgs.nixlore.dev>
In-Reply-To: <279387@nixpkgs.nixlore.dev>
References: <279387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279387/commits/d8566acf2a37ad2b92a346f65433edd571e120b2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apple-fonts/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apple-fonts/package.nix b/pkgs/by-name/ap/apple-fonts/package.nix
index 1a69e540deb3..1576bdf58235 100644
--- a/pkgs/by-name/ap/apple-fonts/package.nix
+++ b/pkgs/by-name/ap/apple-fonts/package.nix
@@ -2,22 +2,22 @@
 
 let
   pro = fetchurl {
-    url = "https://devimages-cdn.apple.com/design/resources/download/SF-Pro.dmg";
+    url = "";
     hash = "sha256-nkuHge3/Vy8lwYx9z+pvsQZfzrNIP4K0OutpPl4yXn0=";
   };
 
   compact = fetchurl {
-    url = "https://devimages-cdn.apple.com/design/resources/download/SF-Compact.dmg";
+    url = "https://archive.org/download/sf-pro_202401/SF-Compact.dmg";
     hash = "sha256-+Q4HInJBl3FLb29/x9utf7A55uh5r79eh/7hdQDdbSI=";
   };
 
   mono = fetchurl {
-    url = "https://devimages-cdn.apple.com/design/resources/download/SF-Mono.dmg";
+    url = "https://archive.org/download/sf-pro_202401/SF-Mono.dmg";
     hash = "sha256-pqkYgJZttKKHqTYobBUjud0fW79dS5tdzYJ23we9TW4=";
   };
 
   ny = fetchurl {
-    url = "https://devimages-cdn.apple.com/design/resources/download/NY.dmg";
+    url = "https://archive.org/download/sf-pro_202401/NY.dmg";
     hash = "sha256-XOiWc4c7Yah+mM7axk8g1gY12vXamQF78Keqd3/0/cE=";
   };
 in
