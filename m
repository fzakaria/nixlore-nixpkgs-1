From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Description should not end with a period
Date: Sat, 07 Sep 2024 16:54:11 +0000
Message-ID: <340339.patch.ab4114ed17a0@nixpkgs.nixlore.dev>
In-Reply-To: <340339@nixpkgs.nixlore.dev>
References: <340339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340339/commits/ab4114ed17a0f17f67e79b95d6c7daa155542a7b
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/pytest-alembic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-alembic/default.nix b/pkgs/development/python-modules/pytest-alembic/default.nix
index 632240c8f2af..636b2b8e2d21 100644
--- a/pkgs/development/python-modules/pytest-alembic/default.nix
+++ b/pkgs/development/python-modules/pytest-alembic/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    description = "Pytest plugin to test alembic migrations (with default tests) and which enables you to write tests specific to your migrations.";
+    description = "Pytest plugin to test alembic migrations (with default tests) and which enables you to write tests specific to your migrations";
     homepage = "https://github.com/schireson/pytest-alembic";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ rcoeurjoly ];
