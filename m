From: "shobu13" <shobu13@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] strawberry-graphql: updated cli optionnal deps removed: unused click dependencie added: new graphlib-backport dependencie
Date: Tue, 22 Oct 2024 10:50:51 +0000
Message-ID: <350455.patch.93a20f606a1c@nixpkgs.nixlore.dev>
In-Reply-To: <350455@nixpkgs.nixlore.dev>
References: <350455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350455/commits/93a20f606a1ca3fd591710d53cffda716fd92dbb
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strawberry-graphql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index cb46289f48b0..d765d02504d4 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -125,11 +125,11 @@ buildPythonPackage rec {
     ];
     chalice = [ chalice ];
     cli = [
-      click
       pygments
       rich
       libcst
       typer
+      graphlib-backport
     ];
     # starlite = [ starlite ];
     # litestar = [ litestar ];
