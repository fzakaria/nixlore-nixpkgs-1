From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.debianbts: Remove unused inputs
Date: Wed, 13 Dec 2023 11:42:33 +0000
Message-ID: <273956.patch.eb60ca8e5295@nixpkgs.nixlore.dev>
In-Reply-To: <273956@nixpkgs.nixlore.dev>
References: <273956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273956/commits/eb60ca8e5295e5a71feb12906d690bc0cc4b8fa0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leftover from f226c9f7ae5c065014d8a20a32fcf5fe1b3ab6c7
---
 pkgs/development/python-modules/debianbts/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/debianbts/default.nix b/pkgs/development/python-modules/debianbts/default.nix
index 67b43fdff3fb..7d0a53e033bc 100644
--- a/pkgs/development/python-modules/debianbts/default.nix
+++ b/pkgs/development/python-modules/debianbts/default.nix
@@ -2,8 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pysimplesoap
-, pytestCheckHook
-, pytest-xdist
 , pythonOlder
 , setuptools
 }:
