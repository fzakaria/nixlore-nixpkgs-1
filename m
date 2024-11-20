From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jrl-cmakemodules: 0-unstable-2024-09-17 -> 0-unstable-2024-11-20
Date: Wed, 20 Nov 2024 23:21:08 +0000
Message-ID: <357705.patch.fb74394f9fde@nixpkgs.nixlore.dev>
In-Reply-To: <357705@nixpkgs.nixlore.dev>
References: <357705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357705/commits/fb74394f9fde19f166903708ee0e33439cf92da6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 22c9bafe6425..71d9e27ad7f5 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "jrl-cmakemodules";
-  version = "0-unstable-2024-09-17";
+  version = "0-unstable-2024-11-20";
 
   src = fetchFromGitHub {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
-    rev = "31e46019beda968ba9e516ad645a951c64256eed";
-    hash = "sha256-pe21tE0ngUYGhEuGSI71TMdwyqTmZhc53hPKHngkTGQ=";
+    rev = "29c0eb4e659304f44d55a0389e2749812d858659";
+    hash = "sha256-a23x0IIvIXJAsi8Z2/ku63hrHuSEC45FqzhxCy/T5tw=";
   };
 
   nativeBuildInputs = [ cmake ];
