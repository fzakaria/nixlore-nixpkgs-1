From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] jrl-cmakemodule: 0-unstable-2024-11-20 -> 0-unstable-2025-01-29
Date: Wed, 12 Feb 2025 14:46:51 +0000
Message-ID: <381478.patch.4a97c4beeb7f@nixpkgs.nixlore.dev>
In-Reply-To: <381478@nixpkgs.nixlore.dev>
References: <381478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381478/commits/4a97c4beeb7fdf5dbfb46878506f0fd051f3955e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 71d9e27ad7f5..ef1489066436 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "jrl-cmakemodules";
-  version = "0-unstable-2024-11-20";
+  version = "0-unstable-2025-01-29";
 
   src = fetchFromGitHub {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
-    rev = "29c0eb4e659304f44d55a0389e2749812d858659";
-    hash = "sha256-a23x0IIvIXJAsi8Z2/ku63hrHuSEC45FqzhxCy/T5tw=";
+    rev = "2ede15d1cb9d66401ba96788444ad64c44ffccd8";
+    hash = "sha256-0o5DKt9BxZlAYTHp/BjzF6eJRP/d6lVlaV5P4xlzKnA=";
   };
 
   nativeBuildInputs = [ cmake ];
