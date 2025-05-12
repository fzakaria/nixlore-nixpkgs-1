From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_nvcc: remove trailing escape
Date: Mon, 12 May 2025 21:21:00 +0000
Message-ID: <406575.patch.681b38580586@nixpkgs.nixlore.dev>
In-Reply-To: <406575@nixpkgs.nixlore.dev>
References: <406575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406575/commits/681b3858058600e1982f724542ec9ad80c58a492
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/fixups/cuda_nvcc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix b/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
index 3dac231a2900..9ffa5880e140 100644
--- a/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
+++ b/pkgs/development/cuda-modules/fixups/cuda_nvcc.nix
@@ -40,7 +40,7 @@ prevAttrs: {
       substituteInPlace bin/nvcc.profile \
         --replace-fail \
           '$(TOP)/$(_NVVM_BRANCH_)' \
-          "''${!outputBin}/nvvm" \
+          "''${!outputBin}/nvvm"
     ''
     + ''
       cat << EOF >> bin/nvcc.profile
