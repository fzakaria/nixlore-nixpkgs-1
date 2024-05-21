From: =?utf-8?q?=C3=93lafur_Bjarki_Bogason?= <olafur@genkiinstruments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neocmakelsp: add multivac61 to maintainers
Date: Tue, 21 May 2024 14:08:50 +0000
Message-ID: <313409.patch.c84934f2cf3f@nixpkgs.nixlore.dev>
In-Reply-To: <313409@nixpkgs.nixlore.dev>
References: <313409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313409/commits/c84934f2cf3f25715ec1c94ab371271beb43f590
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/neocmakelsp/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/language-servers/neocmakelsp/default.nix b/pkgs/development/tools/language-servers/neocmakelsp/default.nix
index d872ed91ab3f..9bab7acfc809 100644
--- a/pkgs/development/tools/language-servers/neocmakelsp/default.nix
+++ b/pkgs/development/tools/language-servers/neocmakelsp/default.nix
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-otEpfykVTJ0DH9n3kO4G/BO2VD6RGp9N6/UX6UAs2jU=";
 
   meta = with lib; {
-    description = "Cmake lsp based on tower-lsp and treesitter";
+    description = "CMake lsp based on tower-lsp and treesitter";
     homepage = "https://github.com/Decodetalkers/neocmakelsp";
     license = licenses.mit;
-    platforms = platforms.linux ++ [ "x86_64-darwin" "aarch64-darwin" ];
-    maintainers = with maintainers; [ rewine ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ rewine multivac61 ];
     mainProgram = "neocmakelsp";
   };
 }
