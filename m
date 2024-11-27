From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dask-awkward: 2024.9.0 -> 2024.11.0
Date: Wed, 27 Nov 2024 07:47:30 +0000
Message-ID: <359517.patch.f6413abd1935@nixpkgs.nixlore.dev>
In-Reply-To: <359517@nixpkgs.nixlore.dev>
References: <359517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359517/commits/f6413abd1935af16d773c9dbd3656f107dd579d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask-contrib/dask-awkward/compare/refs/tags/2024.9.0...2024.11.0

Changelog: https://github.com/dask-contrib/dask-awkward/releases/tag/2024.11.0
---
 pkgs/development/python-modules/dask-awkward/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
index 18bf0952ca2b..aab5e5e3a1a3 100644
--- a/pkgs/development/python-modules/dask-awkward/default.nix
+++ b/pkgs/development/python-modules/dask-awkward/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "dask-awkward";
-  version = "2024.9.0";
+  version = "2024.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
