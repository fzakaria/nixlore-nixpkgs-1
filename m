From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyrail: 0.4.0 -> 0.4.1
Date: Mon, 24 Feb 2025 02:56:04 +0000
Message-ID: <384659.patch.94e5d5b1f709@nixpkgs.nixlore.dev>
In-Reply-To: <384659@nixpkgs.nixlore.dev>
References: <384659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384659/commits/94e5d5b1f709bc40f2ff7d93cbdb95cbb34f2045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tjorim/pyrail/compare/refs/tags/v0.4.0...v0.4.1

Changelog: https://github.com/tjorim/pyrail/releases/tag/v0.4.1
---
 pkgs/development/python-modules/pyrail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrail/default.nix b/pkgs/development/python-modules/pyrail/default.nix
index 1d0003d29af2..dde71a35fd3c 100644
--- a/pkgs/development/python-modules/pyrail/default.nix
+++ b/pkgs/development/python-modules/pyrail/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pyrail";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tjorim";
     repo = "pyrail";
     tag = "v${version}";
-    hash = "sha256-6CE8FrBCVcO88kGwqAMBx9dp5b27oeCm/w1PrEf6a0E=";
+    hash = "sha256-MFsFtspL9cmhwu2oo8wx0Sjx2VpQe92JP9e0M7U8CL8=";
   };
 
   build-system = [ poetry-core ];
