From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.optimistix: 0.0.9 -> 0.0.10
Date: Tue, 24 Dec 2024 15:25:32 +0000
Message-ID: <367942.patch.c2902c82917d@nixpkgs.nixlore.dev>
In-Reply-To: <367942@nixpkgs.nixlore.dev>
References: <367942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367942/commits/c2902c82917dd3c4be6519103ffd67cbe28fa395
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/optimistix/compare/refs/tags/v0.0.9...v0.0.10

Changelog: https://github.com/patrick-kidger/optimistix/releases/tag/v0.0.10
---
 pkgs/development/python-modules/optimistix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/optimistix/default.nix b/pkgs/development/python-modules/optimistix/default.nix
index 5e2809133764..c292b993e232 100644
--- a/pkgs/development/python-modules/optimistix/default.nix
+++ b/pkgs/development/python-modules/optimistix/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "optimistix";
-  version = "0.0.9";
+  version = "0.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "optimistix";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-s8MRPyPObTpgLRm4bxU8F4Su7FKH+MHqtQsxIHb/DN4=";
+    tag = "v${version}";
+    hash = "sha256-stVPHzv0XNd0I31N2Cj0QYrMmhImyx0cablqZfKBFrM=";
   };
 
   build-system = [ hatchling ];
