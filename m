From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_xanmod_latest: 6.7.10 -> 6.7.11
Date: Wed, 27 Mar 2024 09:42:25 +0000
Message-ID: <299453.patch.238727c8c28c@nixpkgs.nixlore.dev>
In-Reply-To: <299453@nixpkgs.nixlore.dev>
References: <299453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299453/commits/238727c8c28cf9c38fda50171061bc34ca4c96fa
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 2f431aa3aae4..e7516189cce9 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -12,8 +12,8 @@ let
   };
 
   mainVariant = {
-    version = "6.7.10";
-    hash = "sha256-uwlvQh11uf1skSdlIz7XdjRkdI/wf3VqEeOP20JO5OU=";
+    version = "6.7.11";
+    hash = "sha256-QmboeWBdhAgesgYoVUbBWrP8toY6fMt9+FhzglEmtiE=";
     variant = "main";
   };
 
