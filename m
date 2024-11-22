From: "Yi-Jyun Pan" <pan93412@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] php84: 8.4.0RC4 -> 8.4.1
Date: Fri, 22 Nov 2024 12:07:13 +0000
Message-ID: <358128.patch.d3cfac63d682@nixpkgs.nixlore.dev>
In-Reply-To: <358128@nixpkgs.nixlore.dev>
References: <358128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358128/commits/d3cfac63d68243d2e6b95390ce665e5a92fcf56d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6838349887e145166d798b55352aed9083e9a99a)
---
 pkgs/development/interpreters/php/8.4.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.4.nix b/pkgs/development/interpreters/php/8.4.nix
index e5abb6760978..13c3b101f5aa 100644
--- a/pkgs/development/interpreters/php/8.4.nix
+++ b/pkgs/development/interpreters/php/8.4.nix
@@ -1,14 +1,11 @@
-{ callPackage, fetchurl, ... }@_args:
+{ callPackage, ... }@_args:
 
 let
   base = callPackage ./generic.nix (
     _args
     // {
-      version = "8.4.0RC4";
-      phpSrc = fetchurl {
-        url = "https://downloads.php.net/~calvinb/php-8.4.0RC4.tar.xz";
-        hash = "sha256-s/ihnYRfSqVlAV/4YZZAfrUzKE60NlrFlT9edK5h3LA=";
-      };
+      version = "8.4.1";
+      hash = "sha256-74onARjtEot2X8MfGYx/RlDIFxQRsPajoaOroR/KzCM=";
     }
   );
 in
