From: "dettlaff" <dettlaff@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] style: fix syntax
Date: Sun, 19 Nov 2023 20:18:06 +0000
Message-ID: <268570.patch.318c4685686f@nixpkgs.nixlore.dev>
In-Reply-To: <268570@nixpkgs.nixlore.dev>
References: <268570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268570/commits/318c4685686fcecdffc71c7b0924b5b0ed041600
X-GitHub-Login: xdettlaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secure-delete/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/secure-delete/package.nix b/pkgs/by-name/se/secure-delete/package.nix
index 079e35e456d2..2c5c9db25116 100644
--- a/pkgs/by-name/se/secure-delete/package.nix
+++ b/pkgs/by-name/se/secure-delete/package.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
       "https://github.com/hackerschoice/THC-Archive/raw/96eeadb00075097c68bc2c6d10b0a7fbd5be8fae/Tools/secure_delete-${version}.tar.gz";
     sha256 = "1mgqvmxwy36rxjzgd1m0k0qjc7xwjs2nwc5v7gqvvwg3vk8ldn59";
   };
-  
+
   patches = [
     (fetchurl {
       url =
