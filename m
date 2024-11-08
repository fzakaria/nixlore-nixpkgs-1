From: =?utf-8?q?Daniel_H=C3=B6xtermann?= <daniel@hxtm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra: 6.1.3 -> 6.2.1
Date: Fri, 08 Nov 2024 08:57:50 +0000
Message-ID: <354429.patch.ba29d1f53554@nixpkgs.nixlore.dev>
In-Reply-To: <354429@nixpkgs.nixlore.dev>
References: <354429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354429/commits/ba29d1f53554feaf3f4545a9354ef3e892d8f8e9
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xpra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 73998f83646b..324fe3aeeb30 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -70,13 +70,13 @@ let
   '';
 in buildPythonApplication rec {
   pname = "xpra";
-  version = "6.1.3";
+  version = "6.2.1";
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
     repo = "xpra";
     rev = "v${version}";
-    hash = "sha256-b21kSHaveRzJhFvdNaFdoQpC9B3Hu0X79EOIjkbvxWk=";
+    hash = "sha256-TdRQcl0o9L37JXWxoWkAw9sAH5eWpynWkCwo1tBwa9s=";
   };
 
   patches = [
