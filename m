From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipatool: 2.1.5 -> 2.1.6
Date: Wed, 12 Feb 2025 08:23:04 +0000
Message-ID: <381394.patch.6c938f6c5d46@nixpkgs.nixlore.dev>
In-Reply-To: <381394@nixpkgs.nixlore.dev>
References: <381394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381394/commits/6c938f6c5d4690d623005d8141d672766dfd2c77
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/majd/ipatool/compare/v2.1.5...v2.1.6

Changelog: https://github.com/majd/ipatool/blob/v2.1.6/CHANGELOG.md
---
 pkgs/by-name/ip/ipatool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipatool/package.nix b/pkgs/by-name/ip/ipatool/package.nix
index b3803294619b..91610e91f4e3 100644
--- a/pkgs/by-name/ip/ipatool/package.nix
+++ b/pkgs/by-name/ip/ipatool/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "ipatool";
-  version = "2.1.5";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "majd";
     repo = "ipatool";
     rev = "v${version}";
-    hash = "sha256-HniMGlT4RaX7OGcQ6z8Ms6O78dWN4iK+ODzmYfxFNPw=";
+    hash = "sha256-NdxYrTy8SzPmy3C9wOQYMdzKKumDMeYe+k8Nu2ku/RY=";
   };
 
   vendorHash = "sha256-/uB4mviMaPyYX59XrRqigOI0YK3necdRC2ZPErai1NU=";
