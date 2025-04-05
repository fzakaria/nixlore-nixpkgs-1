From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: 12.1.0-unstable-2025-03-10 -> 12.1.0-unstable-2025-04-07
Date: Sat, 05 Apr 2025 09:10:45 +0000
Message-ID: <396266.patch.4e96dd49be9f@nixpkgs.nixlore.dev>
In-Reply-To: <396266@nixpkgs.nixlore.dev>
References: <396266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396266/commits/4e96dd49be9ff6da47f1575b8ff076f80b66dabb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flameshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 882685e3ced5..1bd78a3dee6e 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -25,13 +25,13 @@ in
 stdenv'.mkDerivation {
   pname = "flameshot";
   # wlr screenshotting is currently only available on unstable version (>12.1.0)
-  version = "12.1.0-unstable-2025-03-10";
+  version = "12.1.0-unstable-2025-04-07";
 
   src = fetchFromGitHub {
     owner = "flameshot-org";
     repo = "flameshot";
-    rev = "1997aed8a332eeb3b468559bf454c5d78b4d2cbb";
-    hash = "sha256-liiL0/H70XfsG2zM7N+GuIdvd6RE29QXYQLExiYCuvc=";
+    rev = "63a4ab669bba83bdde878963df80a3c4e9331e21";
+    hash = "sha256-+DwWiO41pck3FedtAeTWmshBwQyYNlACCK4M5qhxsas=";
   };
 
   patches = [
