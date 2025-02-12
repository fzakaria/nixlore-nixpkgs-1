From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] Update pkgs/development/python-modules/posting/default.nix
Date: Wed, 12 Feb 2025 13:47:39 +0000
Message-ID: <381460.patch.37194541b5ed@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/37194541b5edc93191fe87d613a51d702a82736c
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/development/python-modules/posting/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index 6419afa572c3..aaa094c9a8af 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -1,4 +1,4 @@
-{ pkgs ? import <nixpkgs> {} }: let
+{ buildPythonPackage, hatchling }: let
   python3Packages = pkgs.python3Packages;
 
   textual-0_86_2 = python3Packages.buildPythonPackage rec {
