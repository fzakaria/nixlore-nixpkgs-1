From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/39] add missing `cctools` to build inputs
Date: Fri, 07 Jun 2024 04:07:17 +0000
Message-ID: <317900.patch.1e3eb89702d3@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/1e3eb89702d3bdde446393e75986e84b66e31ef7
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index abe59520e3a0..e5bd9cc09f5b 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
     curl
     xcbuild
     darwin.DarwinTools
+    darwin.cctools
   ];
 
   buildInputs = [
