From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_xanmod_latest: 6.5.10 -> 6.5.11
Date: Thu, 09 Nov 2023 10:27:20 +0000
Message-ID: <266445.patch.adb763477d35@nixpkgs.nixlore.dev>
In-Reply-To: <266445@nixpkgs.nixlore.dev>
References: <266445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266445/commits/adb763477d35803ca981cb4c3edfeba4dfb57b20
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a5eb1061d9d3..cc0abc4d47bc 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -9,8 +9,8 @@ let
   };
 
   mainVariant = {
-    version = "6.5.10";
-    hash = "sha256-t99LKAmNApcjFVna3ChNZp4O6ag9t2kQVrg8yRsTANg=";
+    version = "6.5.11";
+    hash = "sha256-1bb5LG6JvqX5eNSe2Xyu86HxaqkUVkKUf1H3T7bFkGE=";
     variant = "main";
   };
 
