From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] python3Packages.h5netcdf: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:53 +0000
Message-ID: <383487.patch.3e8fa6fd1483@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/3e8fa6fd14833ab8b98710bfad668e066b545461
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/h5netcdf/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
index 722f5b17a8f8..fee1fb5c7010 100644
--- a/pkgs/development/python-modules/h5netcdf/default.nix
+++ b/pkgs/development/python-modules/h5netcdf/default.nix
@@ -34,8 +34,6 @@ buildPythonPackage rec {
     netcdf4
   ];
 
-  dontUseSetuptoolsCheck = true;
-
   pythonImportsCheck = [ "h5netcdf" ];
 
   meta = with lib; {
