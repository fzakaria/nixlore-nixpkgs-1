From: "DS" <commits@sidhion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tigerbeetle: 0.15.4 -> 0.15.5
Date: Wed, 07 Aug 2024 02:25:20 +0000
Message-ID: <332867.patch.82e7a01fc957@nixpkgs.nixlore.dev>
In-Reply-To: <332867@nixpkgs.nixlore.dev>
References: <332867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332867/commits/82e7a01fc957063b889e56da9d3dd0feae952c10
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigerbeetle/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index 74624d188dd9..e5ec962b6f71 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -10,14 +10,14 @@ let
   platform =
     if stdenvNoCC.hostPlatform.isDarwin then "universal-macos" else stdenvNoCC.hostPlatform.system;
   hash = builtins.getAttr platform {
-    "universal-macos" = "sha256-6aZB6RjSsJf8suweaSdKSq16fRb7PGWuYMNg9twuWN4=";
-    "x86_64-linux" = "sha256-d8V/SS6vzzPHRkxZNShi1r+QFVFDwqrVaESMb0kPWDQ=";
-    "aarch64-linux" = "sha256-nEYGJOWR7OEiEamiwiFpU2bOdtQLvV5O+onNhFKKqZQ=";
+    "universal-macos" = "sha256-ls2QFCiPkXMTiCHo8AXb5bFl118zjtuQAGl26c4huwU=";
+    "x86_64-linux" = "sha256-QjQjP5p2fpOLWNGiU2aMMs2bUEFOWfBZrbPGLTOFozg=";
+    "aarch64-linux" = "sha256-DMxGakZBJhLTgZp7B9lwxilr6yhDVDe/GQCMFaRTWe4=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tigerbeetle";
-  version = "0.15.4";
+  version = "0.15.5";
 
   src = fetchzip {
     url = "https://github.com/tigerbeetle/tigerbeetle/releases/download/${finalAttrs.version}/tigerbeetle-${platform}.zip";
