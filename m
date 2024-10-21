From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lineax: 0.0.6 -> 0.0.7
Date: Mon, 21 Oct 2024 10:57:50 +0000
Message-ID: <350209.patch.1051d82fa8fd@nixpkgs.nixlore.dev>
In-Reply-To: <350209@nixpkgs.nixlore.dev>
References: <350209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350209/commits/1051d82fa8fd02c440ddb9b91749e82c3b5b3ab2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/lineax/compare/refs/tags/v0.0.6...v0.0.7

Changelog: https://github.com/patrick-kidger/lineax/releases/tag/v0.0.7
---
 pkgs/development/python-modules/lineax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lineax/default.nix b/pkgs/development/python-modules/lineax/default.nix
index 8f547bc1d9d7..2680211c58fa 100644
--- a/pkgs/development/python-modules/lineax/default.nix
+++ b/pkgs/development/python-modules/lineax/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "lineax";
-  version = "0.0.6";
+  version = "0.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "lineax";
     rev = "refs/tags/v${version}";
-    hash = "sha256-rM3H+q75F98eEIJkEszWgxD5C5vGK5RlYtVv8GD/VC0=";
+    hash = "sha256-HcFI55Ww/y7ZaUkawj7xWSb7VDTBec3u0ulWL8kTm2c=";
   };
 
   build-system = [ hatchling ];
