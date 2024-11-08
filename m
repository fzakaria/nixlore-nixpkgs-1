From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php84: 8.4.0RC3 -> 8.4.0RC4
Date: Fri, 08 Nov 2024 18:46:06 +0000
Message-ID: <354562.patch.f4d48e740361@nixpkgs.nixlore.dev>
In-Reply-To: <354562@nixpkgs.nixlore.dev>
References: <354562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354562/commits/f4d48e740361e84c4c06585e069e8fee118be12f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/8.4.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.4.nix b/pkgs/development/interpreters/php/8.4.nix
index c794e3963700..e5abb6760978 100644
--- a/pkgs/development/interpreters/php/8.4.nix
+++ b/pkgs/development/interpreters/php/8.4.nix
@@ -4,10 +4,10 @@ let
   base = callPackage ./generic.nix (
     _args
     // {
-      version = "8.4.0RC3";
+      version = "8.4.0RC4";
       phpSrc = fetchurl {
-        url = "https://downloads.php.net/~saki/php-8.4.0RC3.tar.xz";
-        hash = "sha256-6eA5w7NRfH5k+AyoIvuSEY9JgjtQqYwyZXTRSuKHBvY=";
+        url = "https://downloads.php.net/~calvinb/php-8.4.0RC4.tar.xz";
+        hash = "sha256-s/ihnYRfSqVlAV/4YZZAfrUzKE60NlrFlT9edK5h3LA=";
       };
     }
   );
