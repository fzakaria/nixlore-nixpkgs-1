From: "Benedikt Fein" <fein@fim.uni-passau.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: fix typo in darwin build steps
Date: Tue, 14 Jan 2025 18:07:58 +0000
Message-ID: <373797.patch.7dbe3def26de@nixpkgs.nixlore.dev>
In-Reply-To: <373797@nixpkgs.nixlore.dev>
References: <373797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373797/commits/7dbe3def26de8662effe946d409a063d53c3af4d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e001379b54ee4883711dd69fdd545a6874674fb0)
---
 pkgs/by-name/si/sioyek/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index dc4be19cfd06..7836c24ce149 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     if stdenv.isDarwin then
       ''
         cp -r pdf_viewer/shaders sioyek.app/Contents/MacOS/shaders
-        cp pdf_viewer/{prefs,prefs_user,keys,key_user}.config tutorial.pdf sioyek.app/Contents/MacOS/
+        cp pdf_viewer/{prefs,prefs_user,keys,keys_user}.config tutorial.pdf sioyek.app/Contents/MacOS/
 
         mkdir -p $out/Applications $out/bin
         cp -r sioyek.app $out/Applications
