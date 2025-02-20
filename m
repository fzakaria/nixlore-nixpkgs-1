From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] openvscode-server: remove lerna build input
Date: Thu, 20 Feb 2025 13:08:37 +0000
Message-ID: <383648.patch.7c5a5ee3033c@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/7c5a5ee3033cf5d489cdd6bfeda5c4afccc5d45f
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this must have just been removed. it was used in postinstall scripts,
but errored during usage anyway
---
 pkgs/servers/openvscode-server/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 2521de3e426c..b0da16239f3b 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -99,7 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     nodejs.python
-    nodejs.pkgs.lerna
     pkg-config
     makeWrapper
     git
