From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.12.21 -> 6.13.10
Date: Wed, 09 Apr 2025 09:47:45 +0000
Message-ID: <397318.patch.b35e0cf69407@nixpkgs.nixlore.dev>
In-Reply-To: <397318@nixpkgs.nixlore.dev>
References: <397318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397318/commits/b35e0cf69407c9af59f94a073dbea24a160c27f4
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 552e70a547b5..b5f057fa304e 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -14,8 +14,8 @@ let
   # kernel config in the xanmod version commit
   variants = {
     lts = {
-      version = "6.12.21";
-      hash = "sha256-Zb/n+hLho94+6u5BHAmRYfit/kv1xlh/Tp39kI3kfjA=";
+      version = "6.13.10";
+      hash = "sha256-JuDf+60f9CJMB+WxIgzS/HU4D4kY1caKfBWxEriD6Bg=";
     };
     main = {
       version = "6.13.9";
