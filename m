From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.6.37 -> 6.6.39
Date: Fri, 12 Jul 2024 10:41:46 +0000
Message-ID: <326528.patch.a68af291d934@nixpkgs.nixlore.dev>
In-Reply-To: <326528@nixpkgs.nixlore.dev>
References: <326528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326528/commits/a68af291d934588b893787dd641c7546d824f685
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index efba7c47741d..6675c91ef6d5 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -6,8 +6,8 @@ let
   # NOTE: When updating these, please also take a look at the changes done to
   # kernel config in the xanmod version commit
   ltsVariant = {
-    version = "6.6.37";
-    hash = "sha256-EoGRWCa0nqokUzhq+WcmY1RRFv9uDvmrGdXCqZxTJ/U=";
+    version = "6.6.39";
+    hash = "sha256-s8rE92YVz+0SC/VRvItakp7Q6whFzskFkalqku6j43Y=";
     variant = "lts";
   };
 
