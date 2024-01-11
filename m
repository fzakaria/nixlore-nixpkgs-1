From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.polars: revert version to 0.19.12
Date: Thu, 11 Jan 2024 22:30:43 +0000
Message-ID: <280370.patch.57ea7fc6128d@nixpkgs.nixlore.dev>
In-Reply-To: <280370@nixpkgs.nixlore.dev>
References: <280370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280370/commits/57ea7fc6128d3d198cd8d8017aa4541f5a8559cc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 99de747e114427ccc5b31740a6f35bb59f52c2b0 the version was increased
without updating the hash.
---
 pkgs/development/python-modules/polars/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index d967ca27c8ff..9a9bc9f3ead4 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -13,7 +13,7 @@
 }:
 let
   pname = "polars";
-  version = "0.20.0";
+  version = "0.19.12";
   rootSource = fetchFromGitHub {
     owner = "pola-rs";
     repo = "polars";
