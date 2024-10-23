From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxKernel.kernels.linux_lqx: 6.11.2-lqx1 -> v6.11.5-lqx1
Date: Wed, 23 Oct 2024 12:13:15 +0000
Message-ID: <350702.patch.d0037e9629d9@nixpkgs.nixlore.dev>
In-Reply-To: <350702@nixpkgs.nixlore.dev>
References: <350702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350702/commits/d0037e9629d95b367202b9c7872f502f66d9c023
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 65988d74359c..5f222cae02fa 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -12,9 +12,9 @@ let
     };
     # ./update-zen.py lqx
     lqx = {
-      version = "6.11.2"; #lqx
+      version = "6.11.5"; #lqx
       suffix = "lqx1"; #lqx
-      sha256 = "0q5zdzb26azshn1n8fc5zy5n2sa7sz3q4khkjivafz6pyli1wfl8"; #lqx
+      sha256 = "0ql7nw6sph4ai44n66c7l06aj4ibhdy45415yzgibin1jg9rqa6d"; #lqx
       isLqx = true;
     };
   };
