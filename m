From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shellclear: set buildAndTestSubdir
Date: Fri, 24 May 2024 00:17:58 +0000
Message-ID: <314132.patch.392a10f528c6@nixpkgs.nixlore.dev>
In-Reply-To: <314132@nixpkgs.nixlore.dev>
References: <314132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314132/commits/392a10f528c6ad36f94c57daed558dd99cb72df9
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/shellclear/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/shellclear/default.nix b/pkgs/tools/security/shellclear/default.nix
index 32be52bae267..3ab52fda2a70 100644
--- a/pkgs/tools/security/shellclear/default.nix
+++ b/pkgs/tools/security/shellclear/default.nix
@@ -16,6 +16,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-vPd1cFfoSkOnXH3zKQUB0zWDzEtao50AUrUzhpZIkgI=";
 
+  buildAndTestSubdir = "shellclear";
+
   meta = with lib; {
     description = "Secure shell history commands by finding sensitive data";
     homepage = "https://github.com/rusty-ferris-club/shellclear";
