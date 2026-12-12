From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tautulli: 2.19.1 -> 2.19.2
Date: Sat, 12 Dec 2026 00:49:53 +0000
Message-ID: <601112.patch.cc511788bde3@nixpkgs.nixlore.dev>
In-Reply-To: <601112@nixpkgs.nixlore.dev>
References: <601112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601112/commits/cc511788bde31febb5746ffc3987c4525b96e91b
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Tautulli/Tautulli/compare/v2.19.1...v2.19.2

Changelog: https://github.com/Tautulli/Tautulli/releases/tag/v2.19.2
---
 pkgs/by-name/ta/tautulli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tautulli/package.nix b/pkgs/by-name/ta/tautulli/package.nix
index 0c48755f0a34..f64f6a27755a 100644
--- a/pkgs/by-name/ta/tautulli/package.nix
+++ b/pkgs/by-name/ta/tautulli/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tautulli";
-  version = "2.19.1";
+  version = "2.19.2";
   pyproject = false;
 
   disabled = python3Packages.pythonOlder "3.11";
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Tautulli";
     repo = "Tautulli";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-6ObEmi3J2PfcrQ4pKZu00H5LapLpC/dIYHf+EtMuKag=";
+    sha256 = "sha256-iMNBmqdyLVwlR7DapqXDFDrUHrwKzsbVHXiQnfPcjrA=";
   };
 
   postPatch = ''
