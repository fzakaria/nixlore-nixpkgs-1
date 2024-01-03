From: "Andrey" <34392986+TrueBad0ur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] Update pkgs/tools/misc/rogauracore/default.nix
Date: Wed, 03 Jan 2024 21:07:13 +0000
Message-ID: <278570.patch.83269b39a4c3@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/83269b39a4c3962b6b08b1178633965d5ce50bcd
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/tools/misc/rogauracore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/rogauracore/default.nix b/pkgs/tools/misc/rogauracore/default.nix
index 9c38903a811b..57342e483411 100644
--- a/pkgs/tools/misc/rogauracore/default.nix
+++ b/pkgs/tools/misc/rogauracore/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     mv rogauracore $out/bin
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
     homepage = "https://github.com/wroberts/rogauracore";
     maintainers = [ "truebad0ur" ];
