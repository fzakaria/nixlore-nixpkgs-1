From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scs: 3.2.7 -> 3.2.7.post2
Date: Mon, 06 Jan 2025 10:02:56 +0000
Message-ID: <371382.patch.7036d98c47f0@nixpkgs.nixlore.dev>
In-Reply-To: <371382@nixpkgs.nixlore.dev>
References: <371382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371382/commits/7036d98c47f0f46e0fa4dbf747e470242b8ec525
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bodono/scs-python/compare/refs/tags/3.2.7...3.2.7.post2
---
 pkgs/development/python-modules/scs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index 0a738bd584ea..855457eb0195 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "scs";
-  version = "3.2.7";
+  version = "3.2.7.post2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bodono";
     repo = "scs-python";
     tag = version;
-    hash = "sha256-ZhY4h0C8aF3IjD9NMtevcNTSqX+tIUao9bC+WlP+uDk=";
+    hash = "sha256-A626gK30J4e/TrJMXYc+jMgYw7fNcnWfnTeXlyYQNMM=";
     fetchSubmodules = true;
   };
 
