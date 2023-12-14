From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.alembic: set meta.mainProgram
Date: Thu, 14 Dec 2023 12:27:42 +0000
Message-ID: <274210.patch.617fc7ee3cb3@nixpkgs.nixlore.dev>
In-Reply-To: <274210@nixpkgs.nixlore.dev>
References: <274210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274210/commits/617fc7ee3cb34cc585e1f9f39c664c072977f524
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87d8234c214044488eff1c79a6a6af8874038af3)
---
 pkgs/development/python-modules/alembic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/alembic/default.nix b/pkgs/development/python-modules/alembic/default.nix
index c1bb0f1d3c7d..36a6bb79bc27 100644
--- a/pkgs/development/python-modules/alembic/default.nix
+++ b/pkgs/development/python-modules/alembic/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     description = "A database migration tool for SQLAlchemy";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
+    mainProgram = "alembic";
   };
 }
