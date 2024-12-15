From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsume: propagate setuptools build input
Date: Sun, 15 Dec 2024 14:05:58 +0000
Message-ID: <365377.patch.8a046e8d147e@nixpkgs.nixlore.dev>
In-Reply-To: <365377@nixpkgs.nixlore.dev>
References: <365377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365377/commits/8a046e8d147e5904c9c9fe25b0ae5df1b3c1b447
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a07cfb1f4ec979c6050d3c90f72a67947c87fd9)
---
 pkgs/tools/admin/awsume/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/admin/awsume/default.nix b/pkgs/tools/admin/awsume/default.nix
index bd8ed1bd357c..7e2192fd0815 100644
--- a/pkgs/tools/admin/awsume/default.nix
+++ b/pkgs/tools/admin/awsume/default.nix
@@ -9,6 +9,7 @@
   psutil,
   pluggy,
   pyyaml,
+  setuptools,
 }:
 
 buildPythonApplication rec {
@@ -32,6 +33,7 @@ buildPythonApplication rec {
     psutil
     pluggy
     pyyaml
+    setuptools
   ];
 
   postPatch = ''
