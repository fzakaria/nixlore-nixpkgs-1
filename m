From: "Jakuzure Nonon" <shin@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certinfo: 1.0.21 -> 1.0.23
Date: Fri, 02 Aug 2024 11:03:25 +0000
Message-ID: <331740.patch.b2f3d3ac9f4a@nixpkgs.nixlore.dev>
In-Reply-To: <331740@nixpkgs.nixlore.dev>
References: <331740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331740/commits/b2f3d3ac9f4ad1b61dfbcba8dd9b05aaa103fd0e
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/certinfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/certinfo/default.nix b/pkgs/tools/security/certinfo/default.nix
index ea94ff3762b7..f40b2a1eff01 100644
--- a/pkgs/tools/security/certinfo/default.nix
+++ b/pkgs/tools/security/certinfo/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "certinfo";
-  version = "1.0.21";
+  version = "1.0.23";
 
   src = fetchFromGitHub {
     owner = "pete911";
     repo = "certinfo";
     rev = "v${version}";
-    sha256 = "acAjX4M/egAhGVOeEKw5r2wteA/UsWf9fGR/HnhUr/w=";
+    sha256 = "sha256-el7qL2d8z50S+0vyy8zH1W1uNix9PXmDGS5y8P9fIVA=";
   };
 
   # clipboard functionality not working on Darwin
