From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.cftime: add changelog to meta
Date: Sat, 08 Jun 2024 12:15:46 +0000
Message-ID: <318262.patch.c3ee4b7111f9@nixpkgs.nixlore.dev>
In-Reply-To: <318262@nixpkgs.nixlore.dev>
References: <318262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318262/commits/c3ee4b7111f9b370cf9ff1367cb7fa4833bd8766
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cftime/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cftime/default.nix b/pkgs/development/python-modules/cftime/default.nix
index 739d828ef2e5..4ce7e4901870 100644
--- a/pkgs/development/python-modules/cftime/default.nix
+++ b/pkgs/development/python-modules/cftime/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Time-handling functionality from netcdf4-python";
     homepage = "https://github.com/Unidata/cftime";
+    changelog = "https://github.com/Unidata/cftime/blob/v${version}rel/Changelog";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
