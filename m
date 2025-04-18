From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sm64ex: add missing libGL
Date: Fri, 18 Apr 2025 20:50:21 +0000
Message-ID: <399852.patch.86ff920360f2@nixpkgs.nixlore.dev>
In-Reply-To: <399852@nixpkgs.nixlore.dev>
References: <399852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399852/commits/86ff920360f25e4298a877ab8686b9cb93915b22
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed from SDL2 recently
---
 pkgs/by-name/sm/sm64ex/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sm/sm64ex/package.nix b/pkgs/by-name/sm/sm64ex/package.nix
index 2f9ab588451f..b71395284a21 100644
--- a/pkgs/by-name/sm/sm64ex/package.nix
+++ b/pkgs/by-name/sm/sm64ex/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   audiofile,
   SDL2,
+  libGL,
   hexdump,
   sm64baserom,
   region ? "us",
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     audiofile
     SDL2
+    libGL
   ];
 
   enableParallelBuilding = true;
