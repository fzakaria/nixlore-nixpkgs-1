From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.moto: add (trivial) `sns` optional dependency
Date: Mon, 04 Nov 2024 17:57:45 +0000
Message-ID: <353677.patch.26c3a41f6bbc@nixpkgs.nixlore.dev>
In-Reply-To: <353677@nixpkgs.nixlore.dev>
References: <353677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353677/commits/26c3a41f6bbcd14e0e94da776d7f07ebfef62bea
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moto/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index 99a1f58beb1c..118cef585d22 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -162,6 +162,7 @@ buildPythonPackage rec {
       pyyaml
       py-partiql-parser
     ];
+    sns = [ ];
     stepfunctions = [
       antlr4-python3-runtime
       jsonpath-ng
