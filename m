From: "WrenIX" <133280015+wrenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnomeExtensions.pop-shell: unstable-2023-11-10 -> unstable-2024-03-25
Date: Mon, 25 Mar 2024 23:11:11 +0000
Message-ID: <299042.patch.5974ed266d37@nixpkgs.nixlore.dev>
In-Reply-To: <299042@nixpkgs.nixlore.dev>
References: <299042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299042/commits/5974ed266d37ad5a1e66769a91c5c29311d9adb2
X-GitHub-Login: wrenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/pop-shell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
index 2c383b45f48d..4ba917089bbd 100644
--- a/pkgs/desktops/gnome/extensions/pop-shell/default.nix
+++ b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-pop-shell";
-  version = "unstable-2023-11-10";
+  version = "unstable-2024-03-25";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "shell";
-    rev = "aafc9458a47a68c396933c637de00421f5198a2a";
-    hash = "sha256-74lZbEYHj7fufRSbuI2SN9rqbB3gpRa0V96qjAFc01s=";
+    rev = "fd30fe9121000064e3f29db1de02e2fbebbf98a9";
+    hash = "sha256-H9Mzj0lAA+MG9MBba+GtBLIgNAvemsKsYJZasdGFUhM=";
   };
 
   nativeBuildInputs = [ glib gjs typescript ];
