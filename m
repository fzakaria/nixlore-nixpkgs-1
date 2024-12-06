From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_xanmod_latest: 6.11.10 -> 6.11.11
Date: Fri, 06 Dec 2024 19:14:23 +0000
Message-ID: <362536.patch.a4b5b5f89dd5@nixpkgs.nixlore.dev>
In-Reply-To: <362536@nixpkgs.nixlore.dev>
References: <362536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362536/commits/a4b5b5f89dd510deaf69c5b476d66d8897386f90
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index fbe0855e1c4b..84c59780f5c1 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -18,8 +18,8 @@ let
       hash = "sha256-P4B6r3p+Buu1Hf+RQsw5h2oUANVvQvQ4e/2gQcZ0vKw=";
     };
     main = {
-      version = "6.11.10";
-      hash = "sha256-WNzMM+P8c8Mv+FdrwcEPHwv/ppvgN2fiM+SHMmlAPYw=";
+      version = "6.11.11";
+      hash = "sha256-ZBDm6qbzXQhIBVK4EWNI/3WdD7HArwGf5uKCDVBV59c=";
     };
   };
 
