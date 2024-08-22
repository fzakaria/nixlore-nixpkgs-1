From: "Mathias Zhang" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linux_xanmod: 6.6.47 -> 6.6.48
Date: Thu, 22 Aug 2024 17:05:02 +0000
Message-ID: <336581.patch.d807afc5a167@nixpkgs.nixlore.dev>
In-Reply-To: <336581@nixpkgs.nixlore.dev>
References: <336581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336581/commits/d807afc5a16755872ab84b36f5df1814c43385ba
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa4fea2c087e022db3c89a05b61512992f06c320)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 56e072aff409..26b3a1ad70c1 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -6,8 +6,8 @@ let
   # NOTE: When updating these, please also take a look at the changes done to
   # kernel config in the xanmod version commit
   ltsVariant = {
-    version = "6.6.47";
-    hash = "sha256-FF5kOUC3wIGPjf2f9pogaR51L8kdwJIpAmGc1h/LdV8=";
+    version = "6.6.48";
+    hash = "sha256-Ayuq4qKWu/wgG3wiMNrgkcc6BNSUReqileNx4vYMtak=";
     variant = "lts";
   };
 
