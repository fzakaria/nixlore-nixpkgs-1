From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exo: 0-unstable-2024-10-29 -> 0-unstable-2024-11-14
Date: Fri, 15 Nov 2024 18:58:24 +0000
Message-ID: <356251.patch.2b9c54eaeb7e@nixpkgs.nixlore.dev>
In-Reply-To: <356251@nixpkgs.nixlore.dev>
References: <356251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356251/commits/2b9c54eaeb7ed47ba0e5fae7db9fa41b7ab09fca
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index e15312a6cf00..332bc4ac17bc 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "exo";
-  version = "0-unstable-2024-10-29";
+  version = "0-unstable-2024-11-14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
-    rev = "50a1b171f64a75594793147aa39db933ef38aed9";
-    hash = "sha256-hzguPEQDTKBWe8Um+pwJpsctPbQqA6QW5LGknKWFaKo=";
+    rev = "f1eec9fa64a0c14e0ef2eec092b799009b3d4a1e";
+    hash = "sha256-WrJrhMtq+S5VD3oyW1k3fkOHunTzdFk0HavjOXLhIKU=";
   };
 
   build-system = with python3Packages; [ setuptools ];
