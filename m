From: "Hernan" <hernan@hernancosi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] formatting take 2
Date: Thu, 19 Sep 2024 07:21:38 +0000
Message-ID: <342973.patch.25b39b8ce863@nixpkgs.nixlore.dev>
In-Reply-To: <342973@nixpkgs.nixlore.dev>
References: <342973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342973/commits/25b39b8ce86314071063432a95314b147c52f23a
X-GitHub-Login: kodek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code2prompt/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
index 3305dcf67616..d2ee4e20dbce 100644
--- a/pkgs/by-name/co/code2prompt/package.nix
+++ b/pkgs/by-name/co/code2prompt/package.nix
@@ -1,4 +1,12 @@
-{ lib, fetchFromGitHub, rustPlatform, pkg-config, openssl, perl, stdenv, darwin,
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, openssl
+, perl
+, stdenv
+, darwin
+,
 }:
 
 rustPlatform.buildRustPackage rec {
