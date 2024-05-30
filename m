From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/release-combined: add `nixosTests.nix-misc` to blockers
Date: Thu, 30 May 2024 15:42:47 +0000
Message-ID: <315927.patch.413707f48490@nixpkgs.nixlore.dev>
In-Reply-To: <315927@nixpkgs.nixlore.dev>
References: <315927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315927/commits/413707f484902c7b42329faea6c5b9037c13b902
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 10834da35207..7c4d89f28af7 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -102,6 +102,7 @@ in rec {
         (onSystems ["x86_64-linux"] "nixos.tests.installer.swraid")
         (onSystems ["x86_64-linux"] "nixos.tests.installer.zfsroot")
         (onSystems ["x86_64-linux"] "nixos.tests.nixos-rebuild-specialisations")
+        (onFullSupported "nixos.tests.nix-misc.default")
         (onFullSupported "nixos.tests.ipv6")
         (onFullSupported "nixos.tests.keymap.azerty")
         (onFullSupported "nixos.tests.keymap.colemak")
