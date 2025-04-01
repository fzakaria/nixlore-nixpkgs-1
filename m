From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiowebdav2: 0.4.4 -> 0.4.5
Date: Tue, 01 Apr 2025 05:05:53 +0000
Message-ID: <395073.patch.7b366b0c553c@nixpkgs.nixlore.dev>
In-Reply-To: <395073@nixpkgs.nixlore.dev>
References: <395073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395073/commits/7b366b0c553cfadf789d3aad624c40ccf2bd9a25
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpbede/aiowebdav2/compare/refs/tags/v0.4.4...v0.4.5

Changelog: https://github.com/jpbede/aiowebdav2/releases/tag/v0.4.5
---
 pkgs/development/python-modules/aiowebdav2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebdav2/default.nix b/pkgs/development/python-modules/aiowebdav2/default.nix
index 76416639c8eb..dc3efd6b9b95 100644
--- a/pkgs/development/python-modules/aiowebdav2/default.nix
+++ b/pkgs/development/python-modules/aiowebdav2/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "aiowebdav2";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpbede";
     repo = "aiowebdav2";
     tag = "v${version}";
-    hash = "sha256-5GcxOnHG0TqD5rGrekQEpr+4uTfZTSCL+JF9xEISzNM=";
+    hash = "sha256-/oQuXFPWgJIfyw7qyvrD95U6E9/GORLR/K4F/46CIY0=";
   };
 
   build-system = [ poetry-core ];
