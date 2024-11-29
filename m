From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] perkeep: format
Date: Fri, 29 Nov 2024 17:50:51 +0000
Message-ID: <360175.patch.a862b51410e5@nixpkgs.nixlore.dev>
In-Reply-To: <360175@nixpkgs.nixlore.dev>
References: <360175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360175/commits/a862b51410e5fd3f0f62d038ba97a95fd411357b
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pe/perkeep/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perkeep/package.nix b/pkgs/by-name/pe/perkeep/package.nix
index d77b99b6c655..81b12cac4ea9 100644
--- a/pkgs/by-name/pe/perkeep/package.nix
+++ b/pkgs/by-name/pe/perkeep/package.nix
@@ -1,4 +1,9 @@
-{ buildGoModule, fetchurl, fetchFromGitHub, lib }:
+{
+  buildGoModule,
+  fetchurl,
+  fetchFromGitHub,
+  lib,
+}:
 
 let
   gouiJS = fetchurl {
