From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimix-gtk-themes: 2024-04-20 -> 2025-06-20
Date: Tue, 24 Jun 2025 17:03:34 +0000
Message-ID: <419630.patch.5e82217b022f@nixpkgs.nixlore.dev>
In-Reply-To: <419630@nixpkgs.nixlore.dev>
References: <419630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419630/commits/5e82217b022fbbdb32e84669f1c952b0b5b915ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimix-gtk-themes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vimix-gtk-themes/package.nix b/pkgs/by-name/vi/vimix-gtk-themes/package.nix
index 0680efbf689e..0231a5dccbd4 100644
--- a/pkgs/by-name/vi/vimix-gtk-themes/package.nix
+++ b/pkgs/by-name/vi/vimix-gtk-themes/package.nix
@@ -45,13 +45,13 @@ lib.checkListOfEnum "${pname}: theme variants"
   stdenvNoCC.mkDerivation
   rec {
     inherit pname;
-    version = "2024-04-20";
+    version = "2025-06-20";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = "vimix-gtk-themes";
       rev = version;
-      sha256 = "RbAdoix+UWKiLB+04YiPa0UwzO1fFLy56IG1MipmE+E=";
+      sha256 = "uRm6v+Zag4FO7nFVcHhZjVhOfdOeYBZYQym0IBR8+HU=";
     };
 
     nativeBuildInputs = [
