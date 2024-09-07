From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] use build-system instead of nativeBuildInputs
Date: Sat, 07 Sep 2024 16:54:09 +0000
Message-ID: <340339.patch.12a21a6be6a0@nixpkgs.nixlore.dev>
In-Reply-To: <340339@nixpkgs.nixlore.dev>
References: <340339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340339/commits/12a21a6be6a052ddb0998d65d5d5bded7c52e55c
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Radik Islamov <vizid1337@gmail.com>
---
 pkgs/development/python-modules/pytest-alembic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-alembic/default.nix b/pkgs/development/python-modules/pytest-alembic/default.nix
index 9a3d8d37f804..7f0398690629 100644
--- a/pkgs/development/python-modules/pytest-alembic/default.nix
+++ b/pkgs/development/python-modules/pytest-alembic/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-A+Nl+DAK8uhC3iOgS1i6x/nj9BJ0My3lpft+pRdoab8=";
   };
   pyproject = true;
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
   dependencies = [
     alembic
     pytest
