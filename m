From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.icon-hider: 23 -> 24
Date: Sat, 24 Feb 2024 05:29:04 +0000
Message-ID: <291060.patch.91cbaf1b0fb7@nixpkgs.nixlore.dev>
In-Reply-To: <291060@nixpkgs.nixlore.dev>
References: <291060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291060/commits/91cbaf1b0fb7f62b4536e40d28373088d0c5f725
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/icon-hider/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/icon-hider/default.nix b/pkgs/desktops/gnome/extensions/icon-hider/default.nix
index b5b2ae8ec747..d97f7ee8c500 100644
--- a/pkgs/desktops/gnome/extensions/icon-hider/default.nix
+++ b/pkgs/desktops/gnome/extensions/icon-hider/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-icon-hider";
-  version = "23";
+  version = "24";
 
   src = fetchFromGitHub {
     owner = "ikalnytskyi";
     repo = "gnome-shell-extension-icon-hider";
     rev = "v${version}";
-    sha256 = "18c8zkdrmdbghqqz7b450vhgpykgz25mgigwn2nggcb2lxmvm9ks";
+    sha256 = "sha256-/QwVIjmz4S9rN/tMBFUq3QZsuTASBPSrO1XPZLFw5wA=";
   };
 
   passthru = {
