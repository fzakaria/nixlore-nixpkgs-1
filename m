From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opencl-clang: 15.0.1 -> 15.0.3
Date: Sat, 12 Jul 2025 00:07:45 +0000
Message-ID: <424468.patch.e7106ca9629d@nixpkgs.nixlore.dev>
In-Reply-To: <424468@nixpkgs.nixlore.dev>
References: <424468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424468/commits/e7106ca9629d75f25e423a54498badb5348eeec2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-clang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
index 5692510a7188..3b9157221eca 100644
--- a/pkgs/by-name/op/opencl-clang/package.nix
+++ b/pkgs/by-name/op/opencl-clang/package.nix
@@ -56,13 +56,13 @@ let
     };
   };
 
-  version = "15.0.1";
+  version = "15.0.3";
   src = applyPatches {
     src = fetchFromGitHub {
       owner = "intel";
       repo = "opencl-clang";
       tag = "v${version}";
-      hash = "sha256-mUqxe3lZQdhz/CRE1+NU2q5g2Taxlh7nzPwUHOB6I0c=";
+      hash = "sha256-JkYFmnDh7Ot3Br/818aLN33COEG7+xyOf8OhdoJX9Cw=";
     };
 
     patches = [
