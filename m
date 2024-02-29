From: "Victor Aremu" <me@victorare.mu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: update hash
Date: Thu, 29 Feb 2024 06:01:05 +0000
Message-ID: <292253.patch.aaab0c5c0c07@nixpkgs.nixlore.dev>
In-Reply-To: <292253@nixpkgs.nixlore.dev>
References: <292253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292253/commits/aaab0c5c0c074d8f90ebe94827839d11e446eea9
X-GitHub-Login: ahkohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/roon-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
index 75971d63f2c5..15f7f511c0f4 100644
--- a/pkgs/servers/roon-server/default.nix
+++ b/pkgs/servers/roon-server/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-oLHdgOaGnu7hRm863ryf4r05nN8wQL7WKxN3ONG67J4=";
+    hash = "sha256-osyEiefd+Gb7Wfo7mDDeP2QHb2lUTD+dxBzMdsrof0M=";
   };
 
   dontConfigure = true;
