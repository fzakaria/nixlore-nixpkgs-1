From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] libresample: format with `nixfmt-rfc-style`
Date: Sat, 03 Aug 2024 17:50:42 +0000
Message-ID: <332035.patch.1e0e30ab0ba3@nixpkgs.nixlore.dev>
In-Reply-To: <332035@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035/commits/1e0e30ab0ba3779033115ac34893e543e363beda
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresample/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libresample/package.nix b/pkgs/by-name/li/libresample/package.nix
index 6ca1d09ef202..56c4a4445848 100644
--- a/pkgs/by-name/li/libresample/package.nix
+++ b/pkgs/by-name/li/libresample/package.nix
@@ -1,4 +1,9 @@
-{lib, stdenv, fetchurl, cmake}:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+}:
 
 let
   patch = fetchurl {
