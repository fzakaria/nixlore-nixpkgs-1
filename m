From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ox: format with nixfmt-rfc-style
Date: Thu, 07 Nov 2024 18:01:28 +0000
Message-ID: <354285.patch.6aad62aae8a7@nixpkgs.nixlore.dev>
In-Reply-To: <354285@nixpkgs.nixlore.dev>
References: <354285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354285/commits/6aad62aae8a71b9f43f699406228252486914c9b
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/ox/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
index c09d94b7c35c..fe0728c44d47 100644
--- a/pkgs/by-name/ox/ox/package.nix
+++ b/pkgs/by-name/ox/ox/package.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, testers, nix-update-script, ox }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  testers,
+  nix-update-script,
+  ox,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "ox";
