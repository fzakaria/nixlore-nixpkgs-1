From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.html2pdf4doc: 0.0.35 -> 0.1.2
Date: Sat, 12 Dec 2026 16:33:03 +0000
Message-ID: <601420.patch.033158c0ac51@nixpkgs.nixlore.dev>
In-Reply-To: <601420@nixpkgs.nixlore.dev>
References: <601420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601420/commits/033158c0ac51147ab64d4d28958d3514777a137e
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/strictdoc-project/html2pdf4doc_python/compare/0.0.35...0.1.2

Changelog: https://github.com/strictdoc-project/html2pdf4doc_python/releases/tag/0.1.2
Assisted-by: OpenCode (Qwen4-35B-A3B)
---
 pkgs/development/python-modules/html2pdf4doc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html2pdf4doc/default.nix b/pkgs/development/python-modules/html2pdf4doc/default.nix
index c212662a735f..b71637900c89 100644
--- a/pkgs/development/python-modules/html2pdf4doc/default.nix
+++ b/pkgs/development/python-modules/html2pdf4doc/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "html2pdf4doc";
-  version = "0.0.35";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "html2pdf4doc_python";
     tag = finalAttrs.version;
-    hash = "sha256-xq2j39OyBoQPQGpMn7xQiRGq8sBkrqqL8mCjEzSdLAA=";
+    hash = "sha256-9TSDKeKU26lniRWRHyKfdKFMRCvxEq4zZ4UuwzKxzo8=";
   };
 
   build-system = [
