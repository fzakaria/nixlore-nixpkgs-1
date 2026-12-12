From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-lang: 1.20.0 -> 1.20.1
Date: Sat, 12 Dec 2026 04:33:27 +0000
Message-ID: <601161.patch.de111367b306@nixpkgs.nixlore.dev>
In-Reply-To: <601161@nixpkgs.nixlore.dev>
References: <601161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601161/commits/de111367b3064a90be345ef74360103fabc3eebd
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude-Code:GPT-6.2
Assisted-by: Claude-Code:GLM-5.4
---
 pkgs/development/python-modules/warp-lang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index fac3e81ed75e..d89ea3798140 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "warp-lang";
-  version = "1.20.0";
+  version = "1.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5oN4jW+F10ZjN5/z2px1/cWbRHqStGn9h8jOLXiXYnY=";
+    hash = "sha256-sEPyf7BpwTLBMHzCW0pjCb0bQ+qVq64HY02OnBbNsQ8=";
   };
 
   postPatch = ''
