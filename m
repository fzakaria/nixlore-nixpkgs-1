From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whisper-ctranslate2: 0.4.6 -> 0.5.1
Date: Thu, 19 Dec 2024 07:16:12 +0000
Message-ID: <366443.patch.d31d1a9b315f@nixpkgs.nixlore.dev>
In-Reply-To: <366443@nixpkgs.nixlore.dev>
References: <366443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366443/commits/d31d1a9b315f4591804cfd9f0cd4299dc38fb547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Softcatala/whisper-ctranslate2/compare/refs/tags/0.4.6...0.5.1

Changelog: https://github.com/Softcatala/whisper-ctranslate2/releases/tag/0.5.1
---
 pkgs/by-name/wh/whisper-ctranslate2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-ctranslate2/package.nix b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
index 389d6f0daf0d..ade3f8c86cb8 100644
--- a/pkgs/by-name/wh/whisper-ctranslate2/package.nix
+++ b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
@@ -7,7 +7,7 @@
 }:
 let
   pname = "whisper-ctranslate2";
-  version = "0.4.6";
+  version = "0.5.1";
 in
 python3Packages.buildPythonApplication {
   inherit pname version;
@@ -16,8 +16,8 @@ python3Packages.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "Softcatala";
     repo = "whisper-ctranslate2";
-    rev = "refs/tags/${version}";
-    hash = "sha256-sIkZIzSGqPbjg9BMkcciGFr024Pd8ohXl/NdbsxhjH0=";
+    tag = version;
+    hash = "sha256-y1xCycWUxrLwmnk6tlyag0uN0oo6DRQFeIIBw555VjY=";
   };
 
   build-system = [ python3Packages.setuptools ];
