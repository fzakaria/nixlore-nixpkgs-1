From: "MarkTanui" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] omnom: 0-unstable-2024-11-20 -> 0.3.0
Date: Fri, 28 Mar 2025 06:02:03 +0000
Message-ID: <393902.patch.64712f88a710@nixpkgs.nixlore.dev>
In-Reply-To: <393902@nixpkgs.nixlore.dev>
References: <393902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393902/commits/64712f88a710a4943f4650310740c30abd88adc8
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index 0b651a6451cf..ff184dbbd9c3 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "omnom";
-  version = "0-unstable-2024-11-20";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "asciimoo";
     repo = "omnom";
-    rev = "dbf40c9c50b74335286faea7c5070bba11dced83";
-    hash = "sha256-dl0jfFwn+Fd8/aQNhXFNEoDIMgMia2MHZntp0EKhimg=";
+    tag = "v${version}";
+    hash = "sha256-2D+hEOlyjCJQKnLBBO1cXeqTS/QUWraPWPtI8pCf9KM=";
     fetchSubmodules = true;
   };
 
