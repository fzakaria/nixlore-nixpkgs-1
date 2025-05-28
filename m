From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xortool: 1.0.0 -> 1.1.0
Date: Wed, 28 May 2025 11:14:35 +0000
Message-ID: <411713.patch.261c8d0bf2fe@nixpkgs.nixlore.dev>
In-Reply-To: <411713@nixpkgs.nixlore.dev>
References: <411713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411713/commits/261c8d0bf2feff438c8be49677921627c7c53697
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hellman/xortool/compare/refs/tags/v1.0.0...refs/tags/v1.1.0

Changelog: https://github.com/hellman/xortool/releases/tag/v1.1.0
---
 pkgs/by-name/xo/xortool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xortool/package.nix b/pkgs/by-name/xo/xortool/package.nix
index bd1caf0e4185..b570a909e5f0 100644
--- a/pkgs/by-name/xo/xortool/package.nix
+++ b/pkgs/by-name/xo/xortool/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "xortool";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hellman";
     repo = "xortool";
     tag = "v${version}";
-    hash = "sha256-xxaWhGUh/r34eS2TJt8c3Q795OsZOoQLXQllJGJTjqY=";
+    hash = "sha256-KakpXRhBVgUtIiqqvq30u7sIIeXe9vr5aqndOb0cR64=";
   };
 
   build-system = with python3Packages; [ poetry-core ];
