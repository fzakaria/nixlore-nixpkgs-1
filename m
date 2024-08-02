From: "Jiuyang Liu" <liu@jiuyang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.79 -> 1.80
Date: Fri, 02 Aug 2024 19:09:38 +0000
Message-ID: <331832.patch.e95f4261cf4b@nixpkgs.nixlore.dev>
In-Reply-To: <331832@nixpkgs.nixlore.dev>
References: <331832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331832/commits/e95f4261cf4b598a739d6d49d9874a58c08faa3f
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/circt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index 2fb6c21fff10..2c1192828300 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -18,12 +18,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.79";
+  version = "1.80";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-/PEny7+E/s1Y08NigO22uDnhFfMBtccqaI8hsBOO2fI=";
+    hash = "sha256-87LsCJrx6LEJCkiBq/c2RWqenmX9KViGBqKMdmMYRMw=";
     fetchSubmodules = true;
   };
 
