From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux: switch netfilter fix to lore patch URL
Date: Fri, 25 Oct 2024 11:02:45 +0000
Message-ID: <351145.patch.e566ec60a188@nixpkgs.nixlore.dev>
In-Reply-To: <351145@nixpkgs.nixlore.dev>
References: <351145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351145/commits/e566ec60a18893b53ab17f432877ee25d04031ad
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expected to be more stable.

(cherry picked from commit dd50f99e26d30c115ae970e51103f89fde5d2b44)
---
 pkgs/os-specific/linux/kernel/patches.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 70b822870ec6..699962ff80ed 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -71,7 +71,7 @@
   netfilter-typo-fix = {
     name = "netfilter-typo-fix";
     patch = fetchpatch {
-      url = "https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git/patch/?id=306ed1728e8438caed30332e1ab46b28c25fe3d8";
+      url = "https://lore.kernel.org/netdev/20241021094536.81487-3-pablo@netfilter.org/raw";
       hash = "sha256-ZGc1xAIjf+MlV02jhIWZ4jHC742+z/WpN7RenqpU7e4=";
     };
   };
