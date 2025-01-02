From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sblim-sfcc: 2.2.9 -> 2.2.8-unstable-2023-06-26
Date: Thu, 02 Jan 2025 11:44:51 +0000
Message-ID: <370202.patch.7ba55caf754a@nixpkgs.nixlore.dev>
In-Reply-To: <370202@nixpkgs.nixlore.dev>
References: <370202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370202/commits/7ba55caf754a4959c2072110ffe95a363da453cb
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.2.9 was never actually released (at the time of writing) so
the package version should be 2.2.8-unstable since the beginning
---
 pkgs/by-name/sb/sblim-sfcc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sblim-sfcc/package.nix b/pkgs/by-name/sb/sblim-sfcc/package.nix
index fb73c7c0d625..99c566d8e073 100644
--- a/pkgs/by-name/sb/sblim-sfcc/package.nix
+++ b/pkgs/by-name/sb/sblim-sfcc/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sblim-sfcc";
-  version = "2.2.9"; # this is technically 2.2.9-preview
+  version = "2.2.8-unstable-2023-06-26";
 
   src = fetchFromGitHub {
     owner = "kkaempf";
     repo = "sblim-sfcc";
-    rev = "514a76af2020fd6dc6fc380df76cbe27786a76a2";
-    sha256 = "06c1mskl9ixbf26v88w0lvn6v2xd6n5f0jd5mckqrn9j4vmh70hs";
+    rev = "881fccbaf19e26cbef3da1bebe2b42b3a9de1147";
+    hash = "sha256-zXQD+IYuMV5vw27FpTpeCfh/mf0wvKzOvc4bplEDJCw=";
   };
 
   buildInputs = [ curl ];
