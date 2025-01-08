From: "atagen" <atagen@boss.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocaml-systemd: nixfmt
Date: Wed, 08 Jan 2025 05:51:27 +0000
Message-ID: <372037.patch.bdb63d3fdfc6@nixpkgs.nixlore.dev>
In-Reply-To: <372037@nixpkgs.nixlore.dev>
References: <372037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372037/commits/bdb63d3fdfc6fcbe625fbdba10aa8ee8624ef959
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/systemd/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/systemd/default.nix b/pkgs/development/ocaml-modules/systemd/default.nix
index 7046f1b9429e..f729601d3a74 100644
--- a/pkgs/development/ocaml-modules/systemd/default.nix
+++ b/pkgs/development/ocaml-modules/systemd/default.nix
@@ -1,4 +1,9 @@
-{ lib, buildDunePackage, fetchFromGitHub, systemdLibs, }:
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  systemdLibs,
+}:
 buildDunePackage {
   pname = "systemd";
   version = "1.3";
