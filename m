From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.testcontainers: 4.9.2 -> 4.10.0
Date: Wed, 02 Apr 2025 21:11:19 +0000
Message-ID: <395598.patch.070ad51d0221@nixpkgs.nixlore.dev>
In-Reply-To: <395598@nixpkgs.nixlore.dev>
References: <395598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395598/commits/070ad51d02217f65e009379986e5b29d81e08ecc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/testcontainers/testcontainers-python/compare/refs/tags/testcontainers-v4.9.2...testcontainers-v4.10.0

Changelog: https://github.com/testcontainers/testcontainers-python/releases/tag/testcontainers-v4.10.0
---
 pkgs/development/python-modules/testcontainers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
index 55caec1b9afc..0d7f1ea955c7 100644
--- a/pkgs/development/python-modules/testcontainers/default.nix
+++ b/pkgs/development/python-modules/testcontainers/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "testcontainers";
-  version = "4.9.2";
+  version = "4.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "testcontainers";
     repo = "testcontainers-python";
     tag = "testcontainers-v${version}";
-    hash = "sha256-yLoMxRh5hdypwYAimCjOM+C1oaOZGyMj7FsQ2SkapOM=";
+    hash = "sha256-0Pd0GxG6Qh6qMJQSMRBaoE4dqFdWewNtdHf6te5vCeE=";
   };
 
   postPatch = ''
