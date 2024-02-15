From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] julia_110-bin: 1.10.0 -> 1.10.1
Date: Thu, 15 Feb 2024 15:34:13 +0000
Message-ID: <289080.patch.4c95815403ee@nixpkgs.nixlore.dev>
In-Reply-To: <289080@nixpkgs.nixlore.dev>
References: <289080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289080/commits/4c95815403ee3e70e9864e5c9ecb0ed4ac15136f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 8d1d4660236c..7aeab7ff5cb4 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -30,12 +30,12 @@ in
     { });
   julia_110-bin = wrapJulia (callPackage
     (import ./generic-bin.nix {
-      version = "1.10.0";
+      version = "1.10.1";
       sha256 = {
-        x86_64-linux = "a7298207f72f2b27b2ab1ce392a6ea37afbd1fbee0f1f8d190b054dcaba878fe";
-        aarch64-linux = "048d96b4398efd524e94be3f49e8829cf6b30c8f3f4b46c75751a4679635e45b";
-        x86_64-darwin = "eb1cdf2d373ee40412e8f5ee6b4681916f1ead6d794883903619c7bf147d4f46";
-        aarch64-darwin = "dc4ca01b1294c02d47b33ef26d489dc288ac68655a03774870c6872b82a9a7d6";
+        x86_64-linux = "fe924258e55d074410b134195cf6b85cbe8f307fcd05a4fdd23f8944c5941a70";
+        aarch64-linux = "67e912a2b8ae0fd2469a1a42c7d70b18cdf30b06dc717653fac64b710ca0575e";
+        x86_64-darwin = "fb9bfb20e4ea1d1b7e9eeb790a6d495f568a921040134003f749dd84982cd726";
+        aarch64-darwin = "fc7a2e5945deb565354d504bcb4c87fade7ba3d45ef8345e3812aac09664e70e";
       };
     })
     { });
