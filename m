From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] serd: set license as ISC instead of MIT
Date: Fri, 25 Oct 2024 16:33:20 +0000
Message-ID: <351223.patch.951e05b4b794@nixpkgs.nixlore.dev>
In-Reply-To: <351223@nixpkgs.nixlore.dev>
References: <351223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351223/commits/951e05b4b794511edc00cae63f5a6f03d2b6f831
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the top-level COPYING, ISC is the right license to use.
---
 pkgs/development/libraries/serd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/serd/default.nix b/pkgs/development/libraries/serd/default.nix
index 51e1f0264805..ab7002c2c586 100644
--- a/pkgs/development/libraries/serd/default.nix
+++ b/pkgs/development/libraries/serd/default.nix
@@ -51,12 +51,12 @@ stdenv.mkDerivation rec {
     '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "Lightweight C library for RDF syntax which supports reading and writing Turtle and NTriples";
     homepage = "https://drobilla.net/software/serd";
-    license = licenses.mit;
+    license = lib.licenses.isc;
     maintainers = [ ];
     mainProgram = "serdi";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
