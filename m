From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.sacrebleu: 2.5.0 -> 2.5.1
Date: Sat, 08 Feb 2025 08:25:56 +0000
Message-ID: <380295.patch.22b3d78d9f8a@nixpkgs.nixlore.dev>
In-Reply-To: <380295@nixpkgs.nixlore.dev>
References: <380295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380295/commits/22b3d78d9f8a68bcbc8a4de2fe9aae21fe80187c
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mjpost/sacrebleu/blob/v2.5.1/CHANGELOG.md
https://github.com/mjpost/sacrebleu/compare/refs/tags/v2.5.0...refs/tags/v2.5.1
---
 pkgs/development/python-modules/sacrebleu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sacrebleu/default.nix b/pkgs/development/python-modules/sacrebleu/default.nix
index 01cd4961d213..72ea5077cd80 100644
--- a/pkgs/development/python-modules/sacrebleu/default.nix
+++ b/pkgs/development/python-modules/sacrebleu/default.nix
@@ -19,7 +19,7 @@
 }:
 let
   pname = "sacrebleu";
-  version = "2.5.0";
+  version = "2.5.1";
 in
 buildPythonPackage {
   inherit pname version;
@@ -29,7 +29,7 @@ buildPythonPackage {
     owner = "mjpost";
     repo = "sacrebleu";
     tag = "v${version}";
-    hash = "sha256-ErssNc8X376E26maGJo/P19CA7FDxZ4/h6mgRB+YNZc=";
+    hash = "sha256-nLZotWQLrN9hB1fBuDJkvGr4SMvQz8Ucl8ybpNhf9Ic=";
   };
 
   build-system = [ setuptools-scm ];
