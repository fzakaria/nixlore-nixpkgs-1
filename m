From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] openvscode-server: cleanup
Date: Thu, 20 Feb 2025 13:08:39 +0000
Message-ID: <383648.patch.ced374fec03d@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/ced374fec03d8884f05b1b0dbf1ed4244c36f45c
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 0582abd63459..521c1679c780 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
   PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
   NIX_NODEJS_BUILDNPMPACKAGE = "1";
-  makeCacheWritable = true;
 
   nativeBuildInputs = [
     nodejs
