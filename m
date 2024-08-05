From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] xnode-admin must be deployed by default into a netboot system.
Date: Mon, 05 Aug 2024 04:06:51 +0000
Message-ID: <332392.patch.c63971dec540@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/c63971dec540e2efe5777cc753fc00143b4177b0
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/netboot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/packages/netboot.nix b/packages/netboot.nix
index 408b76846e62..3e795c4f5a14 100644
--- a/packages/netboot.nix
+++ b/packages/netboot.nix
@@ -18,7 +18,7 @@ let
       environment = {
         systemPackages = [
           pkgs.nyancat
-#          (pkgs.callPackage ./xnode-admin {})
+          (pkgs.callPackage ./xnode-admin {})
 #          (pkgs.callPackage ./openmesh-core {})
         ];
       };
