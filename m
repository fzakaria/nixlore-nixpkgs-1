From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] mvfst: format with `nixfmt-rfc-style`
Date: Fri, 15 Nov 2024 16:38:18 +0000
Message-ID: <356219.patch.ee8c1b1980f4@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/ee8c1b1980f466183f36b473accf64b58de12aa4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mvfst/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/mvfst/default.nix b/pkgs/development/libraries/mvfst/default.nix
index f99fc041ab97..fe2513b2c220 100644
--- a/pkgs/development/libraries/mvfst/default.nix
+++ b/pkgs/development/libraries/mvfst/default.nix
@@ -1,11 +1,12 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-, fizz
-, folly
-, gflags
-, glog
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  fizz,
+  folly,
+  gflags,
+  glog,
 }:
 
 stdenv.mkDerivation rec {
