From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dask-awkward: 2024.9.0 -> 2024.11.0
Date: Wed, 27 Nov 2024 07:56:00 +0000
Message-ID: <359521.patch.7f970a40186b@nixpkgs.nixlore.dev>
In-Reply-To: <359521@nixpkgs.nixlore.dev>
References: <359521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359521/commits/7f970a40186b7c5834166640d8d3c6ee337d775e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
