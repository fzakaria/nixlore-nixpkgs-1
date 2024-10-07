From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.h5netcdf: drop support for Python 3.6-3.8
Date: Mon, 07 Oct 2024 17:39:25 +0000
Message-ID: <347137.patch.4244afa4f632@nixpkgs.nixlore.dev>
In-Reply-To: <347137@nixpkgs.nixlore.dev>
References: <347137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347137/commits/4244afa4f632b8f9572e3dfb17d6da9f9442426b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/development/python-modules/h5netcdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
index 522dd4fb1cd2..1af2e93f7bc6 100644
--- a/pkgs/development/python-modules/h5netcdf/default.nix
+++ b/pkgs/development/python-modules/h5netcdf/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   version = "1.4.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
