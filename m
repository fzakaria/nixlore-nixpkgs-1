From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.pop-shell: 1.2.0-unstable-2024-12-31 -> 1.2.0-unstable-2025-02-20
Date: Fri, 28 Feb 2025 20:33:27 +0000
Message-ID: <385891.patch.661d9d8a9829@nixpkgs.nixlore.dev>
In-Reply-To: <385891@nixpkgs.nixlore.dev>
References: <385891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385891/commits/661d9d8a98299c7b1c616106c6f3408c4dc094bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/pop-shell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
index 2e2230a1f87f..aa932eb719b8 100644
--- a/pkgs/desktops/gnome/extensions/pop-shell/default.nix
+++ b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-pop-shell";
-  version = "1.2.0-unstable-2024-12-31";
+  version = "1.2.0-unstable-2025-02-20";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "shell";
-    rev = "104269ede04d52caf98734b199d960a3b25b88df";
-    hash = "sha256-rBu/Nn7e03Pvw0oZDL6t+Ms0nesCyOm4GiFY6aYM+HI=";
+    rev = "29869118d1b89e5fa2ee97d11f36f20343ecba4c";
+    hash = "sha256-I1DegY+vG/Yt6jE0cjH3lrzeLsS5Ce43p/zWE+5yYJo=";
   };
 
   nativeBuildInputs = [
