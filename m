From: "deftdawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump exo from 0.0.9-alpha -> 0.0.12-alpha
Date: Thu, 23 Jan 2025 07:39:17 +0000
Message-ID: <376032.patch.1075cafae753@nixpkgs.nixlore.dev>
In-Reply-To: <376032@nixpkgs.nixlore.dev>
References: <376032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376032/commits/1075cafae75330c93111c3c0a6a75207925d93d9
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 9931d0fa15ee..42c5ccc96da9 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "exo";
-  version = "0.0.10-alpha";
+  version = "0.0.12-alpha";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
     tag = "v${version}";
-    hash = "sha256-JJGjr9RLiJ23mPpSsx6exs8hXx/ZkL5rl8i6Xg1vFhY=";
+    hash = "sha256-4rymaTqk5uZpi3uknb+DcWFgJdJdNA14bO9zAsUl9E4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
