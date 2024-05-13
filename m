From: "Chris Fair" <fairct@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update realtek website for kernel module source
Date: Mon, 13 May 2024 02:40:13 +0000
Message-ID: <311238.patch.2a7c649d5247@nixpkgs.nixlore.dev>
In-Reply-To: <311238@nixpkgs.nixlore.dev>
References: <311238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311238/commits/2a7c649d52479363c11cd5c772680fdf8d21e1bc
X-GitHub-Login: fairct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8168/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
index b3e286629e2d..274fcd06ffef 100644
--- a/pkgs/os-specific/linux/r8168/default.nix
+++ b/pkgs/os-specific/linux/r8168/default.nix
@@ -10,7 +10,7 @@ in stdenv.mkDerivation rec {
 
   # This is a mirror. The original website[1] doesn't allow non-interactive
   # downloads, instead emailing you a download link.
-  # [1] https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software
+  # [1] https://www.realtek.com/Download/List?cate_id=584
   # I've verified manually (`diff -r`) that the source code for version 8.053.00
   # is the same as the one available on the realtek website.
   src = fetchFromGitHub {
