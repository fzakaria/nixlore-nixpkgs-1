From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.workos: 10.9.0 -> 11.0.0
Date: Sat, 12 Dec 2026 12:55:49 +0000
Message-ID: <601331.patch.d82268a693b4@nixpkgs.nixlore.dev>
In-Reply-To: <601331@nixpkgs.nixlore.dev>
References: <601331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601331/commits/d82268a693b4b6357313652a40b99af9d8328ca1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/workos/workos-python/compare/v10.9.0...v11.0.0

Changelog: https://github.com/workos/workos-python/blob/refs/tags/v11.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/workos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/workos/default.nix b/pkgs/development/python-modules/workos/default.nix
index 88ccb52bb463..8dfda7193821 100644
--- a/pkgs/development/python-modules/workos/default.nix
+++ b/pkgs/development/python-modules/workos/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "workos";
-  version = "10.9.0";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "workos";
     repo = "workos-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NF7D93EhquwdnPd2mQpgRhXnaT5lLoTJx+CGMMKAkXc=";
+    hash = "sha256-rJb/faj38HNA1tzqZ0MJsl04Ke/L1P+zjLAduCx1njc=";
   };
 
   build-system = [ uv-build ];
