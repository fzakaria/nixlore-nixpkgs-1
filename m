From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] python3Packages.python3-eventlib: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:59:02 +0000
Message-ID: <383487.patch.f40cd8c730a1@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/f40cd8c730a1433f2b315407c6d055996498b3f3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/python3-eventlib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python3-eventlib/default.nix b/pkgs/development/python-modules/python3-eventlib/default.nix
index 0181dfebb87e..0904441944de 100644
--- a/pkgs/development/python-modules/python3-eventlib/default.nix
+++ b/pkgs/development/python-modules/python3-eventlib/default.nix
@@ -28,8 +28,6 @@ buildPythonPackage rec {
     greenlet
   ];
 
-  dontUseSetuptoolsCheck = true;
-
   pythonImportsCheck = [ "eventlib" ];
 
   meta = with lib; {
