From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.optimistix: 0.0.8 -> 0.0.9
Date: Mon, 21 Oct 2024 09:35:27 +0000
Message-ID: <350194.patch.b2d525e17244@nixpkgs.nixlore.dev>
In-Reply-To: <350194@nixpkgs.nixlore.dev>
References: <350194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350194/commits/b2d525e17244a61c674ae17a858901f69a8b5276
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/optimistix/compare/refs/tags/v0.0.8...v0.0.9

Changelog: https://github.com/patrick-kidger/optimistix/releases/tag/v0.0.9
---
 pkgs/development/python-modules/optimistix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optimistix/default.nix b/pkgs/development/python-modules/optimistix/default.nix
index a7cb8b7c5e7e..5e2809133764 100644
--- a/pkgs/development/python-modules/optimistix/default.nix
+++ b/pkgs/development/python-modules/optimistix/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "optimistix";
-  version = "0.0.8";
+  version = "0.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "optimistix";
     rev = "refs/tags/v${version}";
-    hash = "sha256-0ehNApiBoiAb8LFBW81ZCRPsjTVQG8zRTVSAp7oHF8w=";
+    hash = "sha256-s8MRPyPObTpgLRm4bxU8F4Su7FKH+MHqtQsxIHb/DN4=";
   };
 
   build-system = [ hatchling ];
