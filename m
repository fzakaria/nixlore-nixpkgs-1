From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsume: propagate setuptools build input
Date: Fri, 13 Dec 2024 17:31:32 +0000
Message-ID: <364972.patch.7a07cfb1f4ec@nixpkgs.nixlore.dev>
In-Reply-To: <364972@nixpkgs.nixlore.dev>
References: <364972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364972/commits/7a07cfb1f4ec979c6050d3c90f72a67947c87fd9
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awsume/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/admin/awsume/default.nix b/pkgs/tools/admin/awsume/default.nix
index d8b11d583948..267de059adb3 100644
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
