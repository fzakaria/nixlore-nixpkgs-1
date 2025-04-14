From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia_111: 1.11.4 -> 1.11.5
Date: Mon, 14 Apr 2025 23:45:00 +0000
Message-ID: <398713.patch.4afe781eb8e5@nixpkgs.nixlore.dev>
In-Reply-To: <398713@nixpkgs.nixlore.dev>
References: <398713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398713/commits/4afe781eb8e5448a701b7b7e749383aaa7042eb2
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 935f47a22c70..0463248e0a7f 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -79,8 +79,8 @@ in
   );
   julia_111 = wrapJulia (
     callPackage (import ./generic.nix {
-      version = "1.11.4";
-      hash = "sha256-xJNlYtBRKIQtf+K+MHNDM1GeqUpUhhtdC/440QPpa1s=";
+      version = "1.11.5";
+      hash = "sha256-FHYm22toh7+2YSy2zSpI1omAZkn6403HSf3cg3XCxiU=";
       patches = [
         ./patches/1.11/0002-skip-failing-and-flaky-tests.patch
       ];
