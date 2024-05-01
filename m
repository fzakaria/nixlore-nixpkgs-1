From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/interpreters/emilua/default.nix
Date: Wed, 01 May 2024 03:47:09 +0000
Message-ID: <308155.patch.c603e22f55a1@nixpkgs.nixlore.dev>
In-Reply-To: <308155@nixpkgs.nixlore.dev>
References: <308155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308155/commits/c603e22f55a16f2efa57b526f991f90765e33396
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index fb465c9979f0..1e04ab5d78e2 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -101,9 +101,9 @@ stdenv.mkDerivation rec {
   # Skipped test: libpsx
   # Known issue with no-new-privs disabled in the Nix build environment.
   checkPhase = ''
-  runHook preTest
+  runHook preCheck
     meson test --print-errorlogs --no-suite libpsx
-  runHook postTest
+  runHook postCheck
   '';
 
   meta = with lib; {
