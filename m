From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/39] add darwin.sigtool for codesigning
Date: Fri, 07 Jun 2024 04:07:18 +0000
Message-ID: <317900.patch.cb69395a4120@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/cb69395a4120c9ecd5f6ce9fca3bc075031636ef
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index e5bd9cc09f5b..0192b4ad00e1 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
     xcbuild
     darwin.DarwinTools
     darwin.cctools
+    darwin.sigtool
   ];
 
   buildInputs = [
