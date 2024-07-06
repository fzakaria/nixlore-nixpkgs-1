From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ceptre: format via nixfmt
Date: Sat, 06 Jul 2024 19:54:42 +0000
Message-ID: <325113.patch.97eb707293a8@nixpkgs.nixlore.dev>
In-Reply-To: <325113@nixpkgs.nixlore.dev>
References: <325113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325113/commits/97eb707293a83aacf7a0d88b26c037e1baf0facb
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceptre/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/ceptre/package.nix b/pkgs/by-name/ce/ceptre/package.nix
index f73631ff8d3b..2fc3619afb3d 100644
--- a/pkgs/by-name/ce/ceptre/package.nix
+++ b/pkgs/by-name/ce/ceptre/package.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchFromGitHub, mlton }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  mlton,
+}:
 
 stdenv.mkDerivation {
   pname = "ceptre";
