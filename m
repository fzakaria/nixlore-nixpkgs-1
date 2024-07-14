From: "Jiuyang Liu" <liu@jiuyang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.76.0 -> 1.77.0
Date: Sun, 14 Jul 2024 17:38:32 +0000
Message-ID: <327162.patch.cde51ec87855@nixpkgs.nixlore.dev>
In-Reply-To: <327162@nixpkgs.nixlore.dev>
References: <327162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327162/commits/cde51ec87855d4088253dbff0d60c92a41fd5844
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/circt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index a893166082d5..54702bbc744e 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -18,12 +18,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.76.0";
+  version = "1.77.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-L8ELchwUzweS1gzZ8EfnddZu5xMJIVURViwwtPpxylo=";
+    hash = "sha256-eiXyGwvObrhyhj7Nj9wIafmcaRYjZt0Qy4D3D+fEsGs=";
     fetchSubmodules = true;
   };
 
