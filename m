From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ibus-engines.table-chinese: 1.8.2 -> 1.8.3
Date: Sat, 22 Feb 2025 03:50:39 +0000
Message-ID: <384140.patch.672baebe65ca@nixpkgs.nixlore.dev>
In-Reply-To: <384140@nixpkgs.nixlore.dev>
References: <384140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384140/commits/672baebe65cab8abf00d4bb814fbc8c6d31a02d3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-table-chinese/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
index 46a76d88eebd..23341215e279 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
@@ -14,19 +14,19 @@ let
   src = fetchFromGitHub {
     owner = "definite";
     repo = "ibus-table-chinese";
-    rev = "f1f6a3384f021caa3b84c517e2495086f9c34507";
-    sha256 = "14wpw3pvyrrqvg7al37jk2dxqfj9r4zf88j8k2n2lmdc50f3xs7k";
+    rev = "3380c96b5230721e9b80685a719508c505b8137a";
+    hash = "sha256-Ymzkim1k6KQxcSX2LaczRsxV2DYCFxIWI5xulmhOrw8=";
   };
 
   cmakeFedoraSrc = fetchgit {
     url = "https://pagure.io/cmake-fedora.git";
     rev = "7d5297759aef4cd086bdfa30cf6d4b2ad9446992";
-    sha256 = "0mx9jvxpiva9v2ffaqlyny48iqr073h84yw8ln43z2avv11ipr7n";
+    hash = "sha256-9uQbQ9hbiT+IpYh7guA4IOOIiLeeYuWc2EntePuWqVc=";
   };
 in
 stdenv.mkDerivation {
   pname = "ibus-table-chinese";
-  version = "1.8.2";
+  version = "1.8.3";
 
   srcs = [
     src
