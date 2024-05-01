From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/interpreters/emilua/default.nix
Date: Wed, 01 May 2024 03:47:10 +0000
Message-ID: <308155.patch.1f44a4b6abc1@nixpkgs.nixlore.dev>
In-Reply-To: <308155@nixpkgs.nixlore.dev>
References: <308155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308155/commits/1f44a4b6abc1c21183edb008aeae54b18191efef
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 1e04ab5d78e2..97fc3089404a 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -101,9 +101,9 @@ stdenv.mkDerivation rec {
   # Skipped test: libpsx
   # Known issue with no-new-privs disabled in the Nix build environment.
   checkPhase = ''
-  runHook preCheck
+    runHook preCheck
     meson test --print-errorlogs --no-suite libpsx
-  runHook postCheck
+    runHook postCheck
   '';
 
   meta = with lib; {
