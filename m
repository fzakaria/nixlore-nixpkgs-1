From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: 4.3.10 -> 4.3.11
Date: Thu, 17 Apr 2025 18:23:09 +0000
Message-ID: <399537.patch.2867b2aec70b@nixpkgs.nixlore.dev>
In-Reply-To: <399537@nixpkgs.nixlore.dev>
References: <399537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399537/commits/2867b2aec70ba1bb079cc92316f2eece8a3196a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 66dd61875dc9..30c19cb1ab85 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -6,12 +6,12 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "exegol";
-  version = "4.3.10";
+  version = "4.3.11";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-BtOW7EBbFil7yyhL6uayTUUkDldI8+xxolfQZtX+00c=";
+    hash = "sha256-+LnZSFRW7EvG+cPwMStgO6qD4AjOGkLzCarXBrW3Aak=";
   };
 
   build-system = with python3Packages; [ pdm-backend ];
