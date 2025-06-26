From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.openai-whisper: 20240930-unstable-2025-01-04 -> 20250625
Date: Thu, 26 Jun 2025 22:58:46 +0000
Message-ID: <420367.patch.b9341d3020da@nixpkgs.nixlore.dev>
In-Reply-To: <420367@nixpkgs.nixlore.dev>
References: <420367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420367/commits/b9341d3020da02532387da199becbdd07179e86a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openai/whisper/blob/v20250625/CHANGELOG.md
---
 pkgs/development/python-modules/openai-whisper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
index 958c9250f9f8..3774bf9802cc 100644
--- a/pkgs/development/python-modules/openai-whisper/default.nix
+++ b/pkgs/development/python-modules/openai-whisper/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "whisper";
-  version = "20240930-unstable-2025-01-04";
+  version = "20250625";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "whisper";
-    rev = "517a43ecd132a2089d85f4ebc044728a71d49f6e";
-    hash = "sha256-RYcQC70E27gtW4gzoPJU132Dm7CnSg8d2/GEfyUyXU4=";
+    rev = "v${version}";
+    hash = "sha256-Zn2HUCor1eCJBP7q0vpffqhw5SNguz8zCGoPgdt6P+c=";
   };
 
   patches = [
