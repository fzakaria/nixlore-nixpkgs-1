From: "dettlaff" <dettlaff@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] secure-delete: replace sha256 to hash
Date: Mon, 20 Nov 2023 19:03:33 +0000
Message-ID: <268796.patch.8fe1d4da6b63@nixpkgs.nixlore.dev>
In-Reply-To: <268796@nixpkgs.nixlore.dev>
References: <268796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268796/commits/8fe1d4da6b63ac9b21c7bcdee6b24d193164e67f
X-GitHub-Login: xdettlaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/se/secure-delete/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secure-delete/package.nix b/pkgs/by-name/se/secure-delete/package.nix
index 682af34ff132..876f6921fe79 100644
--- a/pkgs/by-name/se/secure-delete/package.nix
+++ b/pkgs/by-name/se/secure-delete/package.nix
@@ -3,10 +3,10 @@
 stdenv.mkDerivation rec {
   pname = "secure-delete";
   version = "3.1";
+
   src = fetchurl {
-    url =
-      "https://github.com/hackerschoice/THC-Archive/raw/96eeadb00075097c68bc2c6d10b0a7fbd5be8fae/Tools/secure_delete-${version}.tar.gz";
-    sha256 = "1mgqvmxwy36rxjzgd1m0k0qjc7xwjs2nwc5v7gqvvwg3vk8ldn59";
+    url = "https://github.com/hackerschoice/THC-Archive/raw/96eeadb00075097c68bc2c6d10b0a7fbd5be8fae/Tools/secure_delete-${version}.tar.gz";
+    hash = "sha256-qdhG0dzj8b3xO7swboWWvB8mMZighva+7NkMz3vd+NU=";
   };
 
   patches = [
