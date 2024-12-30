From: "Stefan Keidel" <1188614+stefankeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixfmt
Date: Mon, 30 Dec 2024 14:52:26 +0000
Message-ID: <369416.patch.7cb046028ff8@nixpkgs.nixlore.dev>
In-Reply-To: <369416@nixpkgs.nixlore.dev>
References: <369416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369416/commits/7cb046028ff83e8faa194a06631cd458c10775db
X-GitHub-Login: stefankeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyphernetes/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cy/cyphernetes/package.nix b/pkgs/by-name/cy/cyphernetes/package.nix
index 4fc4171cdbeb..5c94123dcf4c 100644
--- a/pkgs/by-name/cy/cyphernetes/package.nix
+++ b/pkgs/by-name/cy/cyphernetes/package.nix
@@ -1,4 +1,10 @@
-{ stdenv, lib, buildGoModule, fetchFromGitHub, cyphernetes }:
+{
+  stdenv,
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  cyphernetes,
+}:
 
 buildGoModule rec {
   pname = "cyphernetes";
