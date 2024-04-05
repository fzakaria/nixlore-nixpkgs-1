From: "Cyrill Schenkel" <cyrill.schenkel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poke: 3.2 -> 4.0
Date: Fri, 05 Apr 2024 12:36:20 +0000
Message-ID: <301825.patch.b4454e763ae3@nixpkgs.nixlore.dev>
In-Reply-To: <301825@nixpkgs.nixlore.dev>
References: <301825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301825/commits/b4454e763ae3add5e1f19c3ea5d7f1a7aac0c834
X-GitHub-Login: sirius94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/poke/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
index 4d715d8c7cc4..b2315b6b0056 100644
--- a/pkgs/applications/editors/poke/default.nix
+++ b/pkgs/applications/editors/poke/default.nix
@@ -21,11 +21,11 @@ let
   isCross = stdenv.hostPlatform != stdenv.buildPlatform;
 in stdenv.mkDerivation rec {
   pname = "poke";
-  version = "3.2";
+  version = "4.0";
 
   src = fetchurl {
     url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-dY5VHdU6bM5U7JTY/CH6TWtSon0cJmcgbVmezcdPDZc=";
+    hash = "sha256-ArqyLLH6YVOhtqknyLs81Y1QhUPBRIQqbX7nTxmXOnc=";
   };
 
   outputs = [ "out" "dev" "info" "lib" ]
