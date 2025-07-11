From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlvncc: 0-unstable-2025-04-20 -> 0-unstable-2025-07-07
Date: Fri, 11 Jul 2025 19:40:10 +0000
Message-ID: <424405.patch.a143f7219956@nixpkgs.nixlore.dev>
In-Reply-To: <424405@nixpkgs.nixlore.dev>
References: <424405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424405/commits/a143f72199562a060730d34dbf84ea9b5ec78220
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlvncc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index e4d1b1a68315..33209a300ed9 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation {
   pname = "wlvncc";
-  version = "0-unstable-2025-04-20";
+  version = "0-unstable-2025-07-07";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "wlvncc";
-    rev = "a6a5463a9c69ce4db04d8d699dd58e1ba8560a0a";
-    hash = "sha256-8p2IOQvcjOV5xe0c/RWP6aRHtQnu9tYI7QgcC13sg4k=";
+    rev = "bc6063aeacd4fbe9ac8f58f4ba3c5388b3e1f1f2";
+    hash = "sha256-Udu/CtrNBqnlgZCK2cS8VWNTfHJGXdijTnNIWnAW2Nw=";
   };
 
   nativeBuildInputs = [
