From: "evplus" <positiveev@noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus ensure br_netfilter module is enabled
Date: Wed, 19 Mar 2025 22:03:47 +0000
Message-ID: <391390.patch.c3f61d1cbda0@nixpkgs.nixlore.dev>
In-Reply-To: <391390@nixpkgs.nixlore.dev>
References: <391390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391390/commits/c3f61d1cbda06c9873f60d169194f8c93354d29b
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 76378ed90438..c29c3215b722 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -306,6 +306,7 @@ in
     };
 
     boot.kernelModules = [
+      "br_netfilter"
       "veth"
       "xt_comment"
       "xt_CHECKSUM"
