From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alda: nixfmt
Date: Sat, 21 Dec 2024 06:00:59 +0000
Message-ID: <367017.patch.a3501ed96bfb@nixpkgs.nixlore.dev>
In-Reply-To: <367017@nixpkgs.nixlore.dev>
References: <367017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367017/commits/a3501ed96bfb8b99dea368f0cac90b6eb3a8dc1a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfb258343f5e6e1807a242f513017a96cc8a3e61)
---
 pkgs/by-name/al/alda/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alda/package.nix b/pkgs/by-name/al/alda/package.nix
index f9711c16a573..ca93785ef612 100644
--- a/pkgs/by-name/al/alda/package.nix
+++ b/pkgs/by-name/al/alda/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchurl, makeWrapper, jre }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jre,
+}:
 
 stdenv.mkDerivation rec {
   pname = "alda";
