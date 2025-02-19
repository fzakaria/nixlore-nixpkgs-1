From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] python3Packages.recommonmark: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:59:04 +0000
Message-ID: <383487.patch.3d74ee56c3ad@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/3d74ee56c3ad3c98e7ba8011a8abb4aed2b12b36
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/recommonmark/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/recommonmark/default.nix b/pkgs/development/python-modules/recommonmark/default.nix
index 0569adc5b93e..a61f2804d71f 100644
--- a/pkgs/development/python-modules/recommonmark/default.nix
+++ b/pkgs/development/python-modules/recommonmark/default.nix
@@ -28,8 +28,6 @@ buildPythonPackage rec {
     sphinx
   ];
 
-  dontUseSetuptoolsCheck = true;
-
   disabledTests = [
     # https://github.com/readthedocs/recommonmark/issues/164
     "test_lists"
