From: "Collin Diekvoss" <Collin@Diekvoss.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flaresolverr: 3.3.21-unstable-2025-03-04 -> 3.3.24
Date: Mon, 09 Jun 2025 23:52:14 +0000
Message-ID: <415448.patch.37b94e7967c3@nixpkgs.nixlore.dev>
In-Reply-To: <415448@nixpkgs.nixlore.dev>
References: <415448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415448/commits/37b94e7967c359f5c33bd381ee01299197e1adc1
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flaresolverr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
index a3f6a17a21b8..bbfa8232cd91 100644
--- a/pkgs/by-name/fl/flaresolverr/package.nix
+++ b/pkgs/by-name/fl/flaresolverr/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flaresolverr";
-  version = "3.3.21-unstable-2025-03-04";
+  version = "3.3.24";
 
   src = fetchFromGitHub {
     owner = "FlareSolverr";
     repo = "FlareSolverr";
-    rev = "ce5369dd413cd71a81ce38a5ccd379f6c9352e23";
-    hash = "sha256-cZ/YT4H2OU5l3AosROnkoyT5qrva5lxKshQMS626f2E=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-BIV5+yLTgVQJtxi/F9FwtZ4pYcE2vGHmEgwigMtqwD8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
