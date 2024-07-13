From: "savedram" <michael.savedra@ovo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipse: 1.0.3 -> 1.0.5
Date: Sat, 13 Jul 2024 15:20:41 +0000
Message-ID: <326847.patch.ca5539874502@nixpkgs.nixlore.dev>
In-Reply-To: <326847@nixpkgs.nixlore.dev>
References: <326847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326847/commits/ca55398745026e01c037a4c54a41b13bddcb388c
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
index 417ae4ea44f6..74d43b00920b 100644
--- a/pkgs/by-name/cl/clipse/package.nix
+++ b/pkgs/by-name/cl/clipse/package.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "clipse";
-  version = "1.0.3";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "savedra1";
     repo = "clipse";
     rev = "v${version}";
-    hash = "sha256-EnT4gnP145FoUysL3L87vY1LrlJoPT1VqDEoH2Fqh2g=";
+    hash = "sha256-GYVj3IDIBZjEG9LMCopeucf87+TUcAbvxaVBhm/AkWQ=";
   };
 
   vendorHash = "sha256-QEBRlwNS8K44chB3fMOJZxYnIaWMnuDySIhKfF7XtxM=";
