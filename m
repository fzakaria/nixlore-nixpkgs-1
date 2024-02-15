From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] julia_110-bin: 1.10.1 -> 1.10.2
Date: Thu, 15 Feb 2024 15:34:14 +0000
Message-ID: <289080.patch.25dfe767ba22@nixpkgs.nixlore.dev>
In-Reply-To: <289080@nixpkgs.nixlore.dev>
References: <289080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289080/commits/25dfe767ba228919f6084083a1e521226175e948
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 7aeab7ff5cb4..b1437804287c 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -30,12 +30,12 @@ in
     { });
   julia_110-bin = wrapJulia (callPackage
     (import ./generic-bin.nix {
-      version = "1.10.1";
+      version = "1.10.2";
       sha256 = {
-        x86_64-linux = "fe924258e55d074410b134195cf6b85cbe8f307fcd05a4fdd23f8944c5941a70";
-        aarch64-linux = "67e912a2b8ae0fd2469a1a42c7d70b18cdf30b06dc717653fac64b710ca0575e";
-        x86_64-darwin = "fb9bfb20e4ea1d1b7e9eeb790a6d495f568a921040134003f749dd84982cd726";
-        aarch64-darwin = "fc7a2e5945deb565354d504bcb4c87fade7ba3d45ef8345e3812aac09664e70e";
+        x86_64-linux = "51bccc9bb245197f24e6b2394e6aa69c0dc1e41b4e300b796e17da34ef64db1e";
+        aarch64-linux = "f319ff2812bece0918cb9ea6e0df54cc9412fc5ef8c0589b6a4fea485c07535d";
+        x86_64-darwin = "52679b9285b9aa8354afade8cc5a6c98d30af31ee72e4e879d17cef5dd4d4213";
+        aarch64-darwin = "c7392237725b54d2d145bf56ce362e502596ea4338523a91bf20ce02379cea80";
       };
     })
     { });
