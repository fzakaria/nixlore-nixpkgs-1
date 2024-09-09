From: "Masrkai" <118424417+Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Just updated the version and the hash
Date: Mon, 09 Sep 2024 04:33:35 +0000
Message-ID: <340675.patch.5454918590a8@nixpkgs.nixlore.dev>
In-Reply-To: <340675@nixpkgs.nixlore.dev>
References: <340675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340675/commits/5454918590a8e0f2441d27fe240fecb8ea9b338d
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/super-productivity/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
index bfe8edcd2c97..2e9883ab6ab4 100644
--- a/pkgs/applications/office/super-productivity/default.nix
+++ b/pkgs/applications/office/super-productivity/default.nix
@@ -1,10 +1,4 @@
-{ stdenv
-, lib
-, fetchurl
-, appimageTools
-, makeWrapper
-, electron
-}:
+{ stdenv , lib , fetchurl , appimageTools , makeWrapper , electron }:
 
 stdenv.mkDerivation rec {
   pname = "super-productivity";
