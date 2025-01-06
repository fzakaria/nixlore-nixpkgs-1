From: "Jonathan Zielinski" <jozi@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: 6.10 -> 6.12
Date: Mon, 06 Jan 2025 17:05:19 +0000
Message-ID: <371496.patch.c2c0354f13f7@nixpkgs.nixlore.dev>
In-Reply-To: <371496@nixpkgs.nixlore.dev>
References: <371496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371496/commits/c2c0354f13f79437772ba88c16d338c5c8b691b3
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index fef7cb92342f..c03043400d75 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "squid";
-  version = "6.10";
+  version = "6.12";
 
   src = fetchurl {
     url = "http://www.squid-cache.org/Versions/v6/squid-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Cwexh+cj8Edw3SW+uJrsEgMKFYaWqoiS2HyLJoU0CKc=";
+    hash = "sha256-8986uyYDpRMmbySl1Gmanw12ufVU0YSLZ/nFHNOzy1A=";
   };
 
   nativeBuildInputs = [ pkg-config ];
