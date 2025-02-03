From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-mapnik: remove unused darwin dependency
Date: Mon, 03 Feb 2025 08:54:48 +0000
Message-ID: <379057.patch.05e074850cd3@nixpkgs.nixlore.dev>
In-Reply-To: <379057@nixpkgs.nixlore.dev>
References: <379057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379057/commits/05e074850cd339b02983a3ee6174b4f51286d5c4
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-mapnik/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 6e588bbea701..a948f68e3896 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -23,7 +23,6 @@
   libxml2,
   sqlite,
   pytestCheckHook,
-  darwin,
   sparsehash,
 }:
 
