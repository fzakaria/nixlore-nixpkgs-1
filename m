From: "Benedikt Fein" <fein@fim.uni-passau.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: fix typo in darwin build steps
Date: Sat, 12 Oct 2024 08:04:35 +0000
Message-ID: <348045.patch.e001379b54ee@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045/commits/e001379b54ee4883711dd69fdd545a6874674fb0
X-GitHub-Login: b-fein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index b33eb88dc5ff..23454b3e6980 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     if stdenv.hostPlatform.isDarwin then
       ''
         cp -r pdf_viewer/shaders sioyek.app/Contents/MacOS/shaders
-        cp pdf_viewer/{prefs,prefs_user,keys,key_user}.config tutorial.pdf sioyek.app/Contents/MacOS/
+        cp pdf_viewer/{prefs,prefs_user,keys,keys_user}.config tutorial.pdf sioyek.app/Contents/MacOS/
 
         mkdir -p $out/Applications $out/bin
         cp -r sioyek.app $out/Applications
