From: "Ludovic Ortega" <ludovic.ortega@adminafk.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbootxyz-efi: 2.0.75 -> 2.0.82
Date: Thu, 26 Sep 2024 23:12:06 +0000
Message-ID: <344757.patch.2a4c44498eae@nixpkgs.nixlore.dev>
In-Reply-To: <344757@nixpkgs.nixlore.dev>
References: <344757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344757/commits/2a4c44498eae2275bfe3f6795d72a694b296635a
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovic Ortega <ludovic.ortega@adminafk.fr>
---
 pkgs/tools/misc/netbootxyz-efi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/netbootxyz-efi/default.nix b/pkgs/tools/misc/netbootxyz-efi/default.nix
index f09a86fd76a3..7137f22e8998 100644
--- a/pkgs/tools/misc/netbootxyz-efi/default.nix
+++ b/pkgs/tools/misc/netbootxyz-efi/default.nix
@@ -4,12 +4,12 @@
 
 let
   pname = "netboot.xyz-efi";
-  version = "2.0.75";
+  version = "2.0.82";
 in fetchurl {
   name = "${pname}-${version}";
 
   url = "https://github.com/netbootxyz/netboot.xyz/releases/download/${version}/netboot.xyz.efi";
-  sha256 = "sha256-VaTUwX3S5Bj5eUZAspXNaVm8Y51hURL3xBb1tRdj6Zw=";
+  sha256 = "sha256-cO8MCkroQ0s/j8wnwwIWfnxEvChLeOZw+gD4wrYBAog=";
 
   meta = with lib; {
     homepage = "https://netboot.xyz/";
