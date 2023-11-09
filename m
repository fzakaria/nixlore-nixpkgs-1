From: "zzzsyyy" <me@zzzsy.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux_xanmod: 6.1.61 -> 6.1.62
Date: Thu, 09 Nov 2023 10:27:19 +0000
Message-ID: <266445.patch.c12d0567a394@nixpkgs.nixlore.dev>
In-Reply-To: <266445@nixpkgs.nixlore.dev>
References: <266445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266445/commits/c12d0567a3942aff27b88bcdf6575b580afb4e11
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 843942fd15b4..a5eb1061d9d3 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -3,8 +3,8 @@
 let
   # These names are how they are designated in https://xanmod.org.
   ltsVariant = {
-    version = "6.1.61";
-    hash = "sha256-15dAzCcFUekBlkBfcHWiZ3gourimLp6GlUKeWAddDqo=";
+    version = "6.1.62";
+    hash = "sha256-fo5OQ/MZ+QVdCmLzX0OgFUBedfqrkqp+Ev081RVdtWw=";
     variant = "lts";
   };
 
