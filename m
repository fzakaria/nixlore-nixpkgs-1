From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trigger-control: unstable-2023-06-18 -> 1.5.1
Date: Wed, 29 Nov 2023 19:44:35 +0000
Message-ID: <271016.patch.e6d373ef01a4@nixpkgs.nixlore.dev>
In-Reply-To: <271016@nixpkgs.nixlore.dev>
References: <271016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271016/commits/e6d373ef01a4cfc07ed38d42e899645db86690ea
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/trigger-control/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/games/trigger-control/default.nix b/pkgs/tools/games/trigger-control/default.nix
index 0d1ef9ef1d47..f334d3a5f348 100644
--- a/pkgs/tools/games/trigger-control/default.nix
+++ b/pkgs/tools/games/trigger-control/default.nix
@@ -18,13 +18,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "trigger-control";
-  version = "unstable-2023-06-18";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "Etaash-mathamsetty";
     repo = "trigger-control";
-    rev = "d457ebd9e0844cfc456bfa4fa4bb694bb8ad982a";
-    hash = "sha256-QWhUQ8xqS8oRVF0KUpEthlrOoXmhcfEkIHauDI1/5a8=";
+    rev = "v.${version}";
+    hash = "sha256-wueNjrCPWDw7iCOuXgzWZiweRc3o6SUw3xZGgm078nM=";
   };
 
   nativeBuildInputs = [
