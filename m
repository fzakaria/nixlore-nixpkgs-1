From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: 12.1.0-unstable-2024-08-02 -> 12.1.0-unstable-2024-09-01
Date: Wed, 04 Sep 2024 09:49:29 +0000
Message-ID: <339506.patch.55c63e297cf4@nixpkgs.nixlore.dev>
In-Reply-To: <339506@nixpkgs.nixlore.dev>
References: <339506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339506/commits/55c63e297cf4beeb362f7fa2ce0ada4ca907cae8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flameshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index f8172c2ecc03..c86e5cc62bc8 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -25,13 +25,13 @@ in
 stdenv'.mkDerivation {
   pname = "flameshot";
   # wlr screenshotting is currently only available on unstable version (>12.1.0)
-  version = "12.1.0-unstable-2024-08-02";
+  version = "12.1.0-unstable-2024-09-01";
 
   src = fetchFromGitHub {
     owner = "flameshot-org";
     repo = "flameshot";
-    rev = "fd3772e2abb0b852573fcaa549ba13517f13555c";
-    hash = "sha256-WXUxrirlevqJ+dnXZbN1C1l5ibuSI/DBi5fqPx9nOGQ=";
+    rev = "14a136777cd82ab70f42c13b4bc9418c756d91d2";
+    hash = "sha256-xM99adstwfOOaeecKyWQU3yY0p65pQyFgoz7WJNra98=";
   };
 
   patches = [
