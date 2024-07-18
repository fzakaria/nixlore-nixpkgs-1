From: "Jess Kay" <jesskay@psquid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.brother-ql: Use pypa infrastructure to build
Date: Thu, 18 Jul 2024 22:16:16 +0000
Message-ID: <328273.patch.5bc1418a2b31@nixpkgs.nixlore.dev>
In-Reply-To: <328273@nixpkgs.nixlore.dev>
References: <328273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328273/commits/5bc1418a2b31c70a8c0b6f7aea8c8b8899c2b8ff
X-GitHub-Login: jesskay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
---
 pkgs/development/python-modules/brother-ql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
index b1d27d882cdd..fe305d140960 100644
--- a/pkgs/development/python-modules/brother-ql/default.nix
+++ b/pkgs/development/python-modules/brother-ql/default.nix
@@ -17,7 +17,7 @@
 buildPythonPackage rec {
   pname = "brother-ql";
   version = "0.11.2";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "brother_ql_next";
