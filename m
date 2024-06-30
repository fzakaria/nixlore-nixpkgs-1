From: "charB66" <commit.slacked102@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] fix(nixfmt): trying to pass check again
Date: Sun, 30 Jun 2024 13:34:08 +0000
Message-ID: <323585.patch.be1ed122e223@nixpkgs.nixlore.dev>
In-Reply-To: <323585@nixpkgs.nixlore.dev>
References: <323585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323585/commits/be1ed122e223baa8977c6b330099796ad1cb4ae1
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 6ee587e9d152..ff2b18c53879 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -1,8 +1,4 @@
-{
-  fetchPypi,
-  lib,
-  python3,
-}:
+{ fetchPypi, lib, python3, }:
 python3.pkgs.buildPythonApplication rec {
   pname = "exegol";
   version = "4.3.4";
