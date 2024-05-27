From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepdiff: fix cli binary
Date: Mon, 27 May 2024 06:50:51 +0000
Message-ID: <315022.patch.0b158507ae0e@nixpkgs.nixlore.dev>
In-Reply-To: <315022@nixpkgs.nixlore.dev>
References: <315022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315022/commits/0b158507ae0e0b05c6070052fb53193c734adb74
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e3ef297e121f45665b2e5253f012c2059ffde57)
---
 pkgs/development/python-modules/deepdiff/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
index dc82f8271832..e16fd6e90cc3 100644
--- a/pkgs/development/python-modules/deepdiff/default.nix
+++ b/pkgs/development/python-modules/deepdiff/default.nix
@@ -36,6 +36,7 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
+    click
     ordered-set
     orjson
   ];
