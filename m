From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fim: remove obsolete libpng-config override
Date: Mon, 19 May 2025 16:38:40 +0000
Message-ID: <408783.patch.516e7d4fb559@nixpkgs.nixlore.dev>
In-Reply-To: <408783@nixpkgs.nixlore.dev>
References: <408783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408783/commits/516e7d4fb5598bbeeec6e4cda84f4758a2763441
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fim/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/fim/package.nix b/pkgs/by-name/fi/fim/package.nix
index d31448da9c88..799f706118b0 100644
--- a/pkgs/by-name/fi/fim/package.nix
+++ b/pkgs/by-name/fi/fim/package.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation rec {
   ];
 
   env.LIBAA_CONFIG = lib.getExe' (lib.getDev aalib) "aalib-config";
-  env.LIBPNG_CONFIG = lib.getExe' (lib.getDev libpng) "libpng-config";
   env.NIX_CFLAGS_COMPILE = lib.optionalString x11Support "-lSDL";
 
   meta = with lib; {
