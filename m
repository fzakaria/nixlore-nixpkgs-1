From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bencodetools: format and remove unused rec
Date: Wed, 02 Oct 2024 06:16:15 +0000
Message-ID: <345860.patch.1e5c59ca5a5f@nixpkgs.nixlore.dev>
In-Reply-To: <345860@nixpkgs.nixlore.dev>
References: <345860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345860/commits/1e5c59ca5a5fbd8e7e9981015a9182bf93b0de76
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/bencodetools/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/bencodetools/default.nix b/pkgs/development/libraries/bencodetools/default.nix
index 02b0fe080f41..7a826efa7ef7 100644
--- a/pkgs/development/libraries/bencodetools/default.nix
+++ b/pkgs/development/libraries/bencodetools/default.nix
@@ -1,10 +1,11 @@
-{ stdenv
-, lib
-, fetchFromGitLab
-, python3
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bencodetools";
   version = "unstable-2022-05-11";
 
