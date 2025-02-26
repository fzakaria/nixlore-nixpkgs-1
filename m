From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basedpyright: 1.27.1 -> 1.28.0
Date: Wed, 26 Feb 2025 17:19:24 +0000
Message-ID: <385320.patch.db2b9da243de@nixpkgs.nixlore.dev>
In-Reply-To: <385320@nixpkgs.nixlore.dev>
References: <385320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385320/commits/db2b9da243dea3aa349ab1e140aa5f24db6d78c1
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DetachHead/basedpyright/releases/tag/v1.28.0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/ba/basedpyright/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 17925d011d54..2b35e363a5ea 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -16,13 +16,13 @@
 
 buildNpmPackage rec {
   pname = "basedpyright";
-  version = "1.27.1";
+  version = "1.28.0";
 
   src = fetchFromGitHub {
     owner = "detachhead";
     repo = "basedpyright";
     tag = "v${version}";
-    hash = "sha256-Rl3BcSbTDZERUUOjhf1LXgxni4gB3XiSMMp53OJ7sT8=";
+    hash = "sha256-2jky/76rcoHTgOQnsaZT5hy+GXvwgJAY4R3RLCpD99c=";
   };
 
   npmDepsHash = "sha256-4EFl0hOI6DcpzcSedanQBOrNbHTxR0G7C8L4+7EnESE=";
