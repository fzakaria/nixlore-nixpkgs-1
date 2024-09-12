From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vunnel: 0.23.2 -> 0.27.0
Date: Thu, 12 Sep 2024 07:34:19 +0000
Message-ID: <341335.patch.afc2e2cef533@nixpkgs.nixlore.dev>
In-Reply-To: <341335@nixpkgs.nixlore.dev>
References: <341335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341335/commits/afc2e2cef533f77bad0e5dc20e108d2e2eede565
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/vunnel/compare/refs/tags/v0.23.2...v0.27.0

Changelog: https://github.com/anchore/vunnel/releases/tag/v0.27.0
---
 pkgs/by-name/vu/vunnel/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix
index 49ca6562f59e..bce30922719d 100644
--- a/pkgs/by-name/vu/vunnel/package.nix
+++ b/pkgs/by-name/vu/vunnel/package.nix
@@ -7,20 +7,21 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "vunnel";
-  version = "0.23.2";
+  version = "0.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "vunnel";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wXBfrlb4i4G3Sm0SopvDVGcQ0/hRGtUdzUQYyUj8/Ps=";
+    hash = "sha256-HRwQ2IDTa3dlxTlToiwBvjxjQgD18rv/F5OIuG7FKG8=";
   };
 
   pythonRelaxDeps = [
     "defusedxml"
     "ijson"
     "sqlalchemy"
+    "xsdata"
   ];
 
   build-system = with python3.pkgs; [
