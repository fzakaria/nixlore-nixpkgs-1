From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:34 +0000
Message-ID: <404690.patch.156fae47b524@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/156fae47b524f15c648b63e59b1051026ff4d886
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 6d585ade3f60..e0b998dab0b7 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -4,15 +4,15 @@
   bash,
   coreutils,
   doas,
-  wrapProgram,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation rec {
   pname = "doas-keepenv";
-  version = "%-!";
+  version = "1.0-1";
 
   src = fetchTarball {
-    url = "https://github.com/stas-badzi/doas-keepenv/archive/refs/tags/%.tar.gz";
+    url = "https://github.com/stas-badzi/doas-keepenv/archive/refs/tags/1.0.tar.gz";
     sha256 = "sha256:15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
   };
 
