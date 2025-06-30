From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] build(nodejs): Use nodejs v22 ...
Date: Mon, 30 Jun 2025 15:14:35 +0000
Message-ID: <421273.patch.0f043952c6d7@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/0f043952c6d7d85e6fd2299684138dcc09723189
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  * https://search.nixos.org/packages?&show=electron&channel=unstable
  * https://releases.electronjs.org/release/v35.6.0
---
 pkgs/by-name/th/theia-ide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index efa7ea7e7760..2e2bc6359ca6 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -12,7 +12,7 @@
   autoPatchelfHook,
 
   ## Needed for Executing package.json scripts
-  nodejs_20,
+  nodejs_22,
   python3,
   electron,
 
@@ -57,7 +57,7 @@
 }:
 
 let
-  nodejs = nodejs_20;
+  nodejs = nodejs_22;
 in
 
 stdenv.mkDerivation rec {
