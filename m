From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.alembic: set meta.mainProgram
Date: Sun, 24 Dec 2023 17:56:17 +0000
Message-ID: <276513.patch.617fc7ee3cb3@nixpkgs.nixlore.dev>
In-Reply-To: <276513@nixpkgs.nixlore.dev>
References: <276513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276513/commits/617fc7ee3cb34cc585e1f9f39c664c072977f524
X-GitHub-Login: fd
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
