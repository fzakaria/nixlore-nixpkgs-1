From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] rocmPackages.rocm-thunk: update to 6.1.2
Date: Mon, 22 Apr 2024 06:14:10 +0000
Message-ID: <305920.patch.0a5a0afd4570@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920/commits/0a5a0afd45709bd36a5c22b44bc67db702dad529
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/rocm-thunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocm-thunk/default.nix b/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
index 99a1d3c542d1..b16488ad00c7 100644
--- a/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-thunk";
-  version = "6.0.2";
+  version = "6.1.2";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCT-Thunk-Interface";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-F6Qi+A9DuSx2e4WSfp4cnniKr0CkCZcZqsKwQmmZHhk=";
+    hash = "sha256-gGhAVH46Hn0uJhFs0p7eFjf7fQZdahlELREqaKQN/1s=";
   };
 
   nativeBuildInputs = [
