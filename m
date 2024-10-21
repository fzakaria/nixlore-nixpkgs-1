From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apkleaks: 2.6.2 -> 2.6.3
Date: Mon, 21 Oct 2024 19:09:22 +0000
Message-ID: <350311.patch.f6429b355efc@nixpkgs.nixlore.dev>
In-Reply-To: <350311@nixpkgs.nixlore.dev>
References: <350311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350311/commits/f6429b355efc7f161c9a1f38352fd2ead6ee780c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dwisiswant0/apkleaks/compare/refs/tags/v2.6.2...v2.6.3

Changelog: https://github.com/dwisiswant0/apkleaks/releases/tag/v2.6.3
---
 pkgs/tools/security/apkleaks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/apkleaks/default.nix b/pkgs/tools/security/apkleaks/default.nix
index a8be3c4323c8..17677755409d 100644
--- a/pkgs/tools/security/apkleaks/default.nix
+++ b/pkgs/tools/security/apkleaks/default.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "apkleaks";
-  version = "2.6.2";
+  version = "2.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dwisiswant0";
     repo = "apkleaks";
     rev = "refs/tags/v${version}";
-    hash = "sha256-a7zOowvhV9H91RwNDImN2+ecixY8g3WUotlBQVdmLgA=";
+    hash = "sha256-8P4LZsyq0mSVdE6QhnW3QaaA3UAg4UDBS3jSg7Kg/oY=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
