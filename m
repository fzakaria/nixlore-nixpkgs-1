From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] python3Packages.pyhotonfile: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:59:00 +0000
Message-ID: <383487.patch.2663549ab199@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/2663549ab199d0ed4a00eeff41c32fddf40a5464
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/pyphotonfile/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyphotonfile/default.nix b/pkgs/development/python-modules/pyphotonfile/default.nix
index 315d9c9496ed..9cac35c226d0 100644
--- a/pkgs/development/python-modules/pyphotonfile/default.nix
+++ b/pkgs/development/python-modules/pyphotonfile/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage {
   format = "setuptools";
   inherit version;
 
-  dontUseSetuptoolsCheck = true;
   propagatedBuildInputs = [
     pillow
     numpy
