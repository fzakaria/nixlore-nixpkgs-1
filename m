From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vunnel: 0.29.0 -> 0.30.0
Date: Mon, 24 Feb 2025 23:11:22 +0000
Message-ID: <384894.patch.3dc1a2e4f9c0@nixpkgs.nixlore.dev>
In-Reply-To: <384894@nixpkgs.nixlore.dev>
References: <384894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384894/commits/3dc1a2e4f9c0618427fc959d56b93a68102fcd9c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/vunnel/compare/refs/tags/v0.29.0...v0.30.0

Changelog: https://github.com/anchore/vunnel/releases/tag/v0.30.0
---
 pkgs/by-name/vu/vunnel/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix
index 4c692036f60d..43fcb0c90554 100644
--- a/pkgs/by-name/vu/vunnel/package.nix
+++ b/pkgs/by-name/vu/vunnel/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "vunnel";
-  version = "0.29.0";
+  version = "0.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "vunnel";
     tag = "v${version}";
-    hash = "sha256-oHK855EQglFZrjW30n/z0vgf/NtaXVOcntEWQMcAbDw=";
+    hash = "sha256-sWZ0y4ueUcDlbHh55iplIy0mTJOObVqeUi4hMtefjqc=";
   };
 
   pythonRelaxDeps = [
@@ -43,6 +43,7 @@ python3.pkgs.buildPythonApplication rec {
     mashumaro
     mergedeep
     orjson
+    packageurl-python
     pytest-snapshot
     python-dateutil
     pyyaml
