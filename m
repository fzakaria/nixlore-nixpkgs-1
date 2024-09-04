From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] hyperv-image: double default size
Date: Wed, 04 Sep 2024 12:54:45 +0000
Message-ID: <339535.patch.b6114fd1d563@nixpkgs.nixlore.dev>
In-Reply-To: <339535@nixpkgs.nixlore.dev>
References: <339535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339535/commits/b6114fd1d5632760a0b23c51e12b2b12e3e39de5
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/hyperv-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/hyperv-image.nix b/nixos/modules/virtualisation/hyperv-image.nix
index 615d2f2c9e9d..fe48ce632dcf 100644
--- a/nixos/modules/virtualisation/hyperv-image.nix
+++ b/nixos/modules/virtualisation/hyperv-image.nix
@@ -50,7 +50,7 @@ in
   };
 
   config = {
-    virtualisation.diskSize = lib.mkDefault (2 * 1024);
+    virtualisation.diskSize = lib.mkDefault (4 * 1024);
 
     system.build.hypervImage = import ../../lib/make-disk-image.nix {
       name = cfg.vmDerivationName;
