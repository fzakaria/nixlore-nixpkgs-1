From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc/rl-2505: note change to trivialautovarinit
Date: Wed, 26 Mar 2025 09:30:21 +0000
Message-ID: <393344.patch.6a709c691895@nixpkgs.nixlore.dev>
In-Reply-To: <393344@nixpkgs.nixlore.dev>
References: <393344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393344/commits/6a709c6918954e327674f432092ff867861fb604
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 83a145469622..26f6821b5ae6 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -565,6 +565,8 @@
 - `virtualisation.containers` with backend "podman" now supports rootless containers and `sd_notify(3)`-integration
   based on container healthchecks.
 
+- The hardening flag `trivialautovarinit` now uses zero‐initialisation through the `-ftrivial-auto-var-init=zero` gcc/clang option.
+
 - Cinnamon has been updated to 6.4, please check the [upstream announcement](https://www.linuxmint.com/rel_xia_whatsnew.php) for more details.
   - Following [changes in Mint 22](https://github.com/linuxmint/mintupgrade/commit/f239cde908288b8c250f938e7311c7ffbc16bd59) we are no longer overriding Qt application styles. You can still restore the previous default with `qt.style = "gtk2"` and `qt.platformTheme = "gtk2"`.
   - Following [changes in Mint 20](https://github.com/linuxmint/mintupgrade-legacy/commit/ce15d946ed9a8cb8444abd25088edd824bfb18f6) we are replacing xplayer with celluloid since xplayer is no longer maintained.
