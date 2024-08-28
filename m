From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/rl-2411: Don't mention nemo layer-shell change
Date: Wed, 28 Aug 2024 03:37:16 +0000
Message-ID: <337854.patch.fce9e62bf148@nixpkgs.nixlore.dev>
In-Reply-To: <337854@nixpkgs.nixlore.dev>
References: <337854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337854/commits/fce9e62bf148185cccee98dfd0a8f4610e70ca20
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is dropped again in 6.2.8.

ref: a550001241fd2ee450de1ad1e157e556f0464fd9
ref: 49d0f43f57b0453f895dd72a301bd19de96ba0f5
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index c5387a078a76..d442b7876715 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -399,10 +399,8 @@
 
 - The hooks `yarnConfigHook` and `yarnBuildHook` were added. These should replace `yarn2nix.mkYarnPackage` and other `yarn2nix` related tools. The motivation to get rid of `yarn2nix` tools is the fact that they are too complex and hard to maintain, and they rely upon too much Nix evaluation which is problematic if import-from-derivation is not allowed (see more details at [#296856](https://github.com/NixOS/nixpkgs/issues/296856). The transition from `mkYarnPackage` to `yarn{Config,Build}Hook` is tracked at [#324246](https://github.com/NixOS/nixpkgs/issues/324246).
 
-- Cinnamon has been updated to 6.2.
-  - Following Mint 22 defaults, the Cinnamon module no longer ships geary and hexchat by default.
-  - Nemo is now built with gtk-layer-shell support, note that for now it will be expected to see nemo-desktop
-    listed as a regular entry in Cinnamon Wayland session's window list applet.
+- Cinnamon has been updated to 6.2, please check [upstream announcement](https://www.linuxmint.com/rel_wilma_whatsnew.php) for more details.
+  Following Mint 22 defaults, the Cinnamon module no longer ships geary and hexchat by default.
 
 - The `shadowstack` hardening flag has been added, though disabled by default.
 
