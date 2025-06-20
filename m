From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/development/python-modules/anndata/default.nix
Date: Fri, 20 Jun 2025 22:25:55 +0000
Message-ID: <418562.patch.fe38fee948db@nixpkgs.nixlore.dev>
In-Reply-To: <418562@nixpkgs.nixlore.dev>
References: <418562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418562/commits/fe38fee948dbd7346efd1aef8eb72572aba15120
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <nix@dotlambda.de>
---
 pkgs/development/python-modules/anndata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index cefa214487fd..62e44c6ad64b 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     hash = "sha256-9RDR0veZ8n2sq0kUbAkS2nP57u47cQxmubzuWWYBKBY=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatch-vcs
     hatchling
   ];
