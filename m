From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] python312Packages.flet: relax qrcode constraint
Date: Mon, 21 Oct 2024 22:29:23 +0000
Message-ID: <350361.patch.ffa77e9e2f7d@nixpkgs.nixlore.dev>
In-Reply-To: <350361@nixpkgs.nixlore.dev>
References: <350361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350361/commits/ffa77e9e2f7d38b8997d14e841cf4f5c8b63bb46
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index 7857ff562737..d35a99194358 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "cookiecutter"
     "packaging"
+    "qrcode"
     "watchdog"
     "websockets"
   ];
