From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] sourcehut.todosrht: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:45 +0000
Message-ID: <383487.patch.608c8ab7487f@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/608c8ab7487f0edfab3abc3acd122c5c02e9ef31
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/applications/version-management/sourcehut/todo.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
index e920333c3115..de43d829fb4e 100644
--- a/pkgs/applications/version-management/sourcehut/todo.nix
+++ b/pkgs/applications/version-management/sourcehut/todo.nix
@@ -72,8 +72,6 @@ buildPythonPackage rec {
     pytest
     factory-boy
   ];
-
-  dontUseSetuptoolsCheck = true;
   pythonImportsCheck = [ "todosrht" ];
 
   meta = with lib; {
