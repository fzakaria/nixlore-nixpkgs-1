From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.python-linkplay: remove relaxing of aiofiles
Date: Sun, 27 Oct 2024 10:18:27 +0000
Message-ID: <351617.patch.e027779498ce@nixpkgs.nixlore.dev>
In-Reply-To: <351617@nixpkgs.nixlore.dev>
References: <351617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351617/commits/e027779498ce3f44b80817ace4ade60f3b2251d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-linkplay/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-linkplay/default.nix b/pkgs/development/python-modules/python-linkplay/default.nix
index 696c750e76e1..3efb6a31b201 100644
--- a/pkgs/development/python-modules/python-linkplay/default.nix
+++ b/pkgs/development/python-modules/python-linkplay/default.nix
@@ -27,8 +27,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "aiofiles" ];
-
   dependencies = [
     aiofiles
     aiohttp
