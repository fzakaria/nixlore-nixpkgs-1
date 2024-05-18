From: "Maksim" <namespaceblueberry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pywal16: init at 3.5.5
Date: Sat, 18 May 2024 14:49:23 +0000
Message-ID: <312684.patch.3aa73d31116b@nixpkgs.nixlore.dev>
In-Reply-To: <312684@nixpkgs.nixlore.dev>
References: <312684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312684/commits/3aa73d31116ba6d3c8b7017d1476024377ab97f5
X-GitHub-Login: MyGitHubBlueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suggestion accepted

Co-authored-by: Qyriad <qyriad@gmail.com>
---
 pkgs/development/python-modules/pywal16/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywal16/default.nix b/pkgs/development/python-modules/pywal16/default.nix
index 9d0df711e8b2..fe06be1f584d 100644
--- a/pkgs/development/python-modules/pywal16/default.nix
+++ b/pkgs/development/python-modules/pywal16/default.nix
@@ -4,14 +4,14 @@
 
 
 { lib,
-  python3,
+  buildPythonPackage,
   fetchPypi,
   imagemagick,
   swww, #feh
   ...
 }:
 
-python3.pkgs.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "pywal16";
   version = "3.5.3";
   format = "setuptools";
