From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-install-tools: re-order template to match defaults
Date: Mon, 07 Jul 2025 00:07:39 +0000
Message-ID: <423058.patch.7f0220e95f2a@nixpkgs.nixlore.dev>
In-Reply-To: <423058@nixpkgs.nixlore.dev>
References: <423058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423058/commits/7f0220e95f2a657b77a39754c2a0bc6c2e48b87c
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-generate-config.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
index a6ce77fcba89..892c4bcc8a07 100644
--- a/nixos/tests/nixos-generate-config.nix
+++ b/nixos/tests/nixos-generate-config.nix
@@ -7,8 +7,9 @@
       # OVERRIDDEN
       { config, pkgs, ... }: {
         imports = [ ./hardware-configuration.nix ];
-      $bootLoaderConfig
+
       $nixConfig
+      $bootLoaderConfig
       $desktopConfiguration
       }
     '';
