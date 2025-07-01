From: =?utf-8?q?Emilio_L=C3=B3pez?= <emilio.lopez@trailofbits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libff: remove boost dependency
Date: Tue, 01 Jul 2025 18:11:59 +0000
Message-ID: <421573.patch.050f2cd9963e@nixpkgs.nixlore.dev>
In-Reply-To: <421573@nixpkgs.nixlore.dev>
References: <421573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421573/commits/050f2cd9963e5264440e4b8665d8c8f6036c79e1
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the libff README claims you need Boost to build the library,
there is no current use of it in the codebase.
---
 pkgs/by-name/li/libff/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libff/package.nix b/pkgs/by-name/li/libff/package.nix
index 3a48a3145a44..0a03e00978cf 100644
--- a/pkgs/by-name/li/libff/package.nix
+++ b/pkgs/by-name/li/libff/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  boost,
   gmp,
   openssl,
   pkg-config,
@@ -38,7 +37,6 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
   buildInputs = [
-    boost
     gmp
     openssl
   ];
