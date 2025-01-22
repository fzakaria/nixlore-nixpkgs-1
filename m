From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.sacrebleu: 2.4.2 -> 2.5.0
Date: Wed, 22 Jan 2025 11:43:54 +0000
Message-ID: <375797.patch.6db029063f19@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/6db029063f19f3ec619cf8b2716062a1437c9af6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mjpost/sacrebleu/blob/v{version}/CHANGELOG.md
---
 pkgs/development/python-modules/sacrebleu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sacrebleu/default.nix b/pkgs/development/python-modules/sacrebleu/default.nix
index 602d635a2fe6..c9f167bbf2ee 100644
--- a/pkgs/development/python-modules/sacrebleu/default.nix
+++ b/pkgs/development/python-modules/sacrebleu/default.nix
@@ -16,7 +16,7 @@
 }:
 let
   pname = "sacrebleu";
-  version = "2.4.2";
+  version = "2.5.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -26,7 +26,7 @@ buildPythonPackage {
     owner = "mjpost";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-evSBHvDFOJlE2f9uM+NNCQeABY5lCc3Rs9dq11n7v5c=";
+    hash = "sha256-ErssNc8X376E26maGJo/P19CA7FDxZ4/h6mgRB+YNZc=";
   };
 
   # postPatch = ''
