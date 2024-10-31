From: "Mikhail Klementev" <root@dumpstack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-upgrade: add bash to path
Date: Thu, 31 Oct 2024 08:48:26 +0000
Message-ID: <352569.patch.9d2abb5dfea4@nixpkgs.nixlore.dev>
In-Reply-To: <352569@nixpkgs.nixlore.dev>
References: <352569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352569/commits/9d2abb5dfea4a5c5f49dadc4f70fc6e978d8f941
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index c995016d85c7..273fa664b126 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -194,6 +194,7 @@ in {
       } // config.networking.proxy.envVars;
 
       path = with pkgs; [
+        bash
         coreutils
         gnutar
         xz.bin
