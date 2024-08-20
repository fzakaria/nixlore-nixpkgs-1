From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] jnr-posix: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 21:42:49 +0000
Message-ID: <336172.patch.2a862ab78b02@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172/commits/2a862ab78b02d17fa8227c2a39c9a0e35b683ca8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jn/jnr-posix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jn/jnr-posix/package.nix b/pkgs/by-name/jn/jnr-posix/package.nix
index 8ae46e7f5dc8..80f35d3d827d 100644
--- a/pkgs/by-name/jn/jnr-posix/package.nix
+++ b/pkgs/by-name/jn/jnr-posix/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -D target/${pname}-${version}.jar $out/share/java/${pname}-${version}.jar
+    install -D target/jnr-posix-${version}.jar $out/share/java/jnr-posix-${version}.jar
 
     runHook postInstall
   '';
