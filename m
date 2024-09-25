From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wandb: Remove pathtools dependency
Date: Wed, 25 Sep 2024 02:24:55 +0000
Message-ID: <344338.patch.f3e1328a0bbd@nixpkgs.nixlore.dev>
In-Reply-To: <344338@nixpkgs.nixlore.dev>
References: <344338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344338/commits/f3e1328a0bbd252f79b8b8a7b34150c898e88976
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on-behalf-of: @Abi-Andromeda <abi@dromeda.com.au>
---
 pkgs/development/python-modules/wandb/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index fbd5d9baabf5..a773c2aceff1 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -31,7 +31,6 @@
   nbformat,
   pandas,
   parameterized,
-  pathtools,
   protobuf,
   psutil,
   pydantic,
@@ -85,7 +84,6 @@ buildPythonPackage rec {
     click
     docker-pycreds
     gitpython
-    pathtools
     protobuf
     psutil
     pyyaml
