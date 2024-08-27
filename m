From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-combined: add nextcloud basic test
Date: Tue, 27 Aug 2024 21:39:39 +0000
Message-ID: <337807.patch.aba87878a141@nixpkgs.nixlore.dev>
In-Reply-To: <337807@nixpkgs.nixlore.dev>
References: <337807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337807/commits/aba87878a141ca0db718fdc213abed514a77e921
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ensure that nextcloud works at least in the most basic configuration
---
 nixos/release-combined.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 00ab7efb03b4..86626b3b5710 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -82,6 +82,7 @@ in rec {
         (onFullSupported "nixos.tests.gitlab")
         (onFullSupported "nixos.tests.gnome")
         (onFullSupported "nixos.tests.gnome-xorg")
+        (onFullSupported "nixos.tests.nextcloud.basic29")
         # FIXME: broken by QEMU 8.2.3 upgrade, reenable when fixed
         # Upstream issue: https://gitlab.com/qemu-project/qemu/-/issues/2321
         # (onSystems ["x86_64-linux"] "nixos.tests.hibernate")
