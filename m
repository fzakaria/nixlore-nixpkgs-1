From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update default.nix
Date: Mon, 01 Jan 2024 04:06:05 +0000
Message-ID: <278003.patch.359fb6dc4468@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/359fb6dc4468ddb4a899d1e2142d47369b8fd4fb
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysqlite3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
index 7ed411c8e858..5c533bbc03b3 100644
--- a/pkgs/development/python-modules/pysqlite3/default.nix
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , python
 , sqlite
-, pytestCheckHook
+, pytestCheckHook 
 }:
 
 buildPythonPackage rec {
