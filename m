From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pyghmi: remove nativeBuildInputs
Date: Fri, 21 Feb 2025 08:49:07 +0000
Message-ID: <383866.patch.604bc7aafb2f@nixpkgs.nixlore.dev>
In-Reply-To: <383866@nixpkgs.nixlore.dev>
References: <383866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383866/commits/604bc7aafb2fbf20e71ed144aaf064ce11f00181
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pyghmi/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
index f2aec6979c53..63be8307d296 100644
--- a/pkgs/development/python-modules/pyghmi/default.nix
+++ b/pkgs/development/python-modules/pyghmi/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
 
   build-system = [ pbr setuptools ];
 
-  nativeBuildInputs = [ wheel ];
-
   nativeCheckInputs = [
     coverage
     oslotest
