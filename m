From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] python3Packages.esptool: import in python3Packages
Date: Sat, 24 Aug 2024 11:26:35 +0000
Message-ID: <336992.patch.f1d6fccff02d@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992/commits/f1d6fccff02d123b8b20d669aeef143205710db7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97660887b83d..7090be24f4e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4024,6 +4024,8 @@ self: super: with self; {
 
   esprima = callPackage ../development/python-modules/esprima { };
 
+  esptool = toPythonModule pkgs.esptool;
+
   escapism = callPackage ../development/python-modules/escapism { };
 
   essentials = callPackage ../development/python-modules/essentials { };
