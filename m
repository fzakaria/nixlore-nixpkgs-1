From: "Crony Akatsuki" <crony@cronyakatsuki.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Bump eletron in make-wrapper.
Date: Mon, 01 Apr 2024 11:43:12 +0000
Message-ID: <300666.patch.8342d77fac39@nixpkgs.nixlore.dev>
In-Reply-To: <300666@nixpkgs.nixlore.dev>
References: <300666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300666/commits/8342d77fac3904210b65ff6c2a0db9b4ddb7fa75
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/feishin/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/feishin/linux.nix b/pkgs/applications/audio/feishin/linux.nix
index 9a3864f60815..11eb96f11e88 100644
--- a/pkgs/applications/audio/feishin/linux.nix
+++ b/pkgs/applications/audio/feishin/linux.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     cp -r resources $out/share/${pname}/
     cp -r locales $out/share/${pname}/
 
-    makeWrapper ${electron_24}/bin/electron $out/bin/${pname} \
+    makeWrapper ${electron_26}/bin/electron $out/bin/${pname} \
       --add-flags $out/share/${pname}/app.asar
     install -m 444 -D "${desktopItem}/share/applications/"* \
       -t $out/share/applications/
