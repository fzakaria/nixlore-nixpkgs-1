From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualisation/azure-images: drop outdated list...
Date: Fri, 30 Aug 2024 15:40:11 +0000
Message-ID: <338426.patch.6b6a7fbc3aef@nixpkgs.nixlore.dev>
In-Reply-To: <338426@nixpkgs.nixlore.dev>
References: <338426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338426/commits/6b6a7fbc3aef95cddbc9661a986f42607cb58878
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This list of microsoft-hosted, pre-built azure-images might have been
useful, but it hasn't seen any updates since NixOS 16.0.9, eight years
ago. As there is also no in-tree usage, and the results of a quick
GitHub search yielded no out-tree usage which was *not* either about
the same age or looked like vendored copies of this list, this seems
safe to drop to me.
---
 nixos/modules/virtualisation/azure-images.nix | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/azure-images.nix

diff --git a/nixos/modules/virtualisation/azure-images.nix b/nixos/modules/virtualisation/azure-images.nix
deleted file mode 100644
index 22c82fc14f65..000000000000
--- a/nixos/modules/virtualisation/azure-images.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-let self = {
-  "16.09" = "https://nixos.blob.core.windows.net/images/nixos-image-16.09.1694.019dcc3-x86_64-linux.vhd";
-
-  latest = self."16.09";
-}; in self
