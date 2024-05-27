From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] Revert "supergfxctl-plasmoid: init at 2.0.0"
Date: Mon, 27 May 2024 21:51:54 +0000
Message-ID: <315196.patch.14cc5f8fae6f@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/14cc5f8fae6f147088cc8b8b3be5c16d5e26aa72
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b3fddc82be8710efe17fb87509a9f23f306531e3.
---
 pkgs/by-name/su/supergfxctl-plasmoid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
index 9141881c7a62..22dc43103839 100644
--- a/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
+++ b/pkgs/by-name/su/supergfxctl-plasmoid/package.nix
@@ -18,10 +18,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    kdePackages.wrapQtAppsHook
   ];
 
   buildInputs = [
+    kdePackages.wrapQtAppsHook
     kdePackages.libplasma
   ];
 
