From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-geo-type: 0.3.12 -> 0.3.13
Date: Thu, 12 Jun 2025 23:28:20 +0000
Message-ID: <416285.patch.edd2a6cdf13d@nixpkgs.nixlore.dev>
In-Reply-To: <416285@nixpkgs.nixlore.dev>
References: <416285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416285/commits/edd2a6cdf13da514596e3e1655c7a0febf203feb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/google-cloud-python/compare/refs/tags/google-geo-type-v0.3.12...refs/tags/google-geo-type-v0.3.13

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-geo-type-v0.3.13/packages/google-geo-type/CHANGELOG.md
---
 pkgs/development/python-modules/google-geo-type/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-geo-type/default.nix b/pkgs/development/python-modules/google-geo-type/default.nix
index 799aa784e8bf..eacfc022a157 100644
--- a/pkgs/development/python-modules/google-geo-type/default.nix
+++ b/pkgs/development/python-modules/google-geo-type/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "google-geo-type";
-  version = "0.3.12";
+  version = "0.3.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-geo-type-v${version}";
-    hash = "sha256-5PzidE1CWN+pt7+gcAtbuXyL/pq6cnn0MCRkBfmeUSw=";
+    hash = "sha256-VYkgkVrUgBiUEFF2J8ZFrh2Sw7h653stYxNcpYfRAj4=";
   };
 
   sourceRoot = "${src.name}/packages/google-geo-type";
