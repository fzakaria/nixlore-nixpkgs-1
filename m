From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python312Packages.mypy-boto3-wisdom: 1.36.0 -> 1.37.0
Date: Fri, 21 Feb 2025 02:54:25 +0000
Message-ID: <383826.patch.92cb7712bbeb@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/92cb7712bbeb2fdfd7328715cb9588ae7c091e81
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 61cc0e449501..b0f721e06c72 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1406,8 +1406,8 @@ rec {
       "sha256-eO6jC+Ypn01Im6GXo7KufnzDe1ZzASdU5fE1dPJ9KjQ=";
 
   mypy-boto3-wisdom =
-    buildMypyBoto3Package "wisdom" "1.36.0"
-      "sha256-5lMYZjiUIxoSX1RhixACXY8ch4AGXQsC5/WrPpHZzuQ=";
+    buildMypyBoto3Package "wisdom" "1.37.0"
+      "sha256-zCSw+g6/g5GANZTLTrse93B3kNRGNfIfIANLZmHnz1U=";
 
   mypy-boto3-workdocs =
     buildMypyBoto3Package "workdocs" "1.36.0"
