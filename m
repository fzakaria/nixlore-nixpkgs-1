From: "Daniel Albert" <git@esclear.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fava: 1.29 -> 1.30
Date: Sat, 18 Jan 2025 23:27:03 +0000
Message-ID: <374904.patch.cc6f8088fe44@nixpkgs.nixlore.dev>
In-Reply-To: <374904@nixpkgs.nixlore.dev>
References: <374904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374904/commits/cc6f8088fe44ef45120d03ccf5c8070c2a3f1190
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for beancount version 3:
https://github.com/beancount/fava/blob/v1.30/CHANGES#L4-L19
---
 pkgs/by-name/fa/fava/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
index fa17fdda10f0..cf346b7c3640 100644
--- a/pkgs/by-name/fa/fava/package.nix
+++ b/pkgs/by-name/fa/fava/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "fava";
-  version = "1.28";
+  version = "1.29";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-sWHVkR0/0VMGzH5OMxOCK4usf7G0odzMtr82ESRQhrk=";
+    hash = "sha256-UZZ142FchYXqPtHb6EWnKjV+xtJ0Gvu+SovTH6+kVn8=";
   };
 
   postPatch = ''
