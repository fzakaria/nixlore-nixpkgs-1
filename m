From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] helmsman: nixfmt-rfc-style
Date: Tue, 31 Dec 2024 13:46:00 +0000
Message-ID: <369671.patch.ccd72d4a3010@nixpkgs.nixlore.dev>
In-Reply-To: <369671@nixpkgs.nixlore.dev>
References: <369671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369671/commits/ccd72d4a30103a37296d0f8c0d3990d32dc736e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a141face92ff0b03c8d9613178399089b7483aed)
---
 pkgs/by-name/he/helmsman/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helmsman/package.nix b/pkgs/by-name/he/helmsman/package.nix
index ad4fc5edaee0..d477fec2940b 100644
--- a/pkgs/by-name/he/helmsman/package.nix
+++ b/pkgs/by-name/he/helmsman/package.nix
@@ -1,4 +1,9 @@
-{ lib, buildGoModule, fetchFromGitHub, ... }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  ...
+}:
 
 buildGoModule rec {
   pname = "helmsman";
