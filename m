From: "shobu13" <shobu13@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] strawberry-graphql: adding typer to CLI optional deps
Date: Tue, 22 Oct 2024 10:50:50 +0000
Message-ID: <350455.patch.fb31567c1007@nixpkgs.nixlore.dev>
In-Reply-To: <350455@nixpkgs.nixlore.dev>
References: <350455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350455/commits/fb31567c10075a74f931c92d1a9de2e2dcebb1e4
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strawberry-graphql/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 95fd2c9161b9..cb46289f48b0 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -129,6 +129,7 @@ buildPythonPackage rec {
       pygments
       rich
       libcst
+      typer
     ];
     # starlite = [ starlite ];
     # litestar = [ litestar ];
