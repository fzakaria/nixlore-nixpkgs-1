From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-bgrt-plymouth: 0-unstable-2023-03-10 -> 0-unstable-2024-10-25
Date: Mon, 02 Dec 2024 01:05:45 +0000
Message-ID: <360927.patch.deafd40c2560@nixpkgs.nixlore.dev>
In-Reply-To: <360927@nixpkgs.nixlore.dev>
References: <360927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360927/commits/deafd40c256058cff8a2e6a2fb76ebcbc48cfd1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix b/pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix
index 3a0246247e1f..009773b7fa25 100644
--- a/pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix
+++ b/pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   name = "nixos-bgrt-plymouth";
-  version = "0-unstable-2023-03-10";
+  version = "0-unstable-2024-10-25";
 
   src = fetchFromGitHub {
     repo = "plymouth-theme-nixos-bgrt";
     owner = "helsinki-systems";
-    rev = "0771e04f13b6b908d815b506472afb1c9a2c81ae";
-    hash = "sha256-aF4Ro5z4G6LS40ENwFDH8CgV7ldfhzqekuSph/DMQoo=";
+    rev = "9b3913c38212463f3e21e8e805eead8f332215fa";
+    hash = "sha256-VmNATLInItV2uMYJgpo8ywBUtfiqgcspPkRL9ws5zag=";
   };
 
   dontConfigure = true;
