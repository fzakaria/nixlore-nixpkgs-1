From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linux_xanmod: 6.12.22 -> 6.12.23
Date: Wed, 09 Apr 2025 20:19:54 +0000
Message-ID: <397468.patch.e5d3cabd164e@nixpkgs.nixlore.dev>
In-Reply-To: <397468@nixpkgs.nixlore.dev>
References: <397468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397468/commits/e5d3cabd164e6e23f3fcb63d32d0eb699e70f431
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a65d77fd873f..a96cae049100 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -14,8 +14,8 @@ let
   # kernel config in the xanmod version commit
   variants = {
     lts = {
-      version = "6.12.22";
-      hash = "sha256-N3i9JTFt1+UKxqwJnMmw8Z1P+aVa2A/r5Erk3YAOJVc=";
+      version = "6.12.23";
+      hash = "sha256-OBsKzXcFLwqidotHDmPwKFtBX9zRC7DoDR4hhWZUv/E=";
     };
     main = {
       version = "6.13.10";
