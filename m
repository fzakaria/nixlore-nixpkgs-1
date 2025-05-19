From: "Marcos Benevides" <marcos.schonfinkel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/op/openinfraquote/package.nix
Date: Mon, 19 May 2025 01:00:25 +0000
Message-ID: <408563.patch.0b85c9cc8cbe@nixpkgs.nixlore.dev>
In-Reply-To: <408563@nixpkgs.nixlore.dev>
References: <408563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408563/commits/0b85c9cc8cbe24c60a3d95ab6d3898f2413493aa
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
---
 pkgs/by-name/op/openinfraquote/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openinfraquote/package.nix b/pkgs/by-name/op/openinfraquote/package.nix
index 2fe681881593..98acaab3398a 100644
--- a/pkgs/by-name/op/openinfraquote/package.nix
+++ b/pkgs/by-name/op/openinfraquote/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontBuild = true;
   dontStrip = stdenv.hostPlatform.isDarwin;
 
-  unpackPhase = ''
+  unpackCmd = ''
     tar -xzf $src
   '';
 
