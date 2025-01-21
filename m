From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0.0.9-alpha -> 0.0.10-alpha
Date: Tue, 21 Jan 2025 17:24:49 +0000
Message-ID: <375597.patch.06eb65540a78@nixpkgs.nixlore.dev>
In-Reply-To: <375597@nixpkgs.nixlore.dev>
References: <375597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375597/commits/06eb65540a786eac0ad1f2920a9a3816a3b467b9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exo-explore/exo/compare/refs/tags/v0.0.9-alpha...0.0.10-alpha

Changelog: https://github.com/exo-explore/exo/releases/tag/v0.0.10-alpha
---
 pkgs/by-name/ex/exo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index ea5877437013..9931d0fa15ee 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "exo";
-  version = "0.0.9-alpha";
+  version = "0.0.10-alpha";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
     tag = "v${version}";
-    hash = "sha256-H3Jxq0GS3Ha9cDsIHCsTupD0/Mp80Mxf2NvAyZytTb0=";
+    hash = "sha256-JJGjr9RLiJ23mPpSsx6exs8hXx/ZkL5rl8i6Xg1vFhY=";
   };
 
   build-system = with python3Packages; [ setuptools ];
