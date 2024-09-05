From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.plotly: Add kaleido to dependencies
Date: Thu, 05 Sep 2024 16:24:25 +0000
Message-ID: <339839.patch.56c8ff99ce38@nixpkgs.nixlore.dev>
In-Reply-To: <339839@nixpkgs.nixlore.dev>
References: <339839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339839/commits/56c8ff99ce383f2a2584c6d4388e985e91bc744a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 534c90d223c32bf88b7aba3399fa69936c25fbf6)
---
 pkgs/development/python-modules/plotly/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 541155fcf4ff..a563ddee8bda 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -6,6 +6,7 @@
   requests,
   six,
   tenacity,
+  kaleido,
 }:
 
 buildPythonPackage rec {
@@ -23,6 +24,7 @@ buildPythonPackage rec {
     requests
     six
     tenacity
+    kaleido
   ];
 
   # No tests in archive
