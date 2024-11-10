From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] doc/release-notes: document cargo-tauri v2
Date: Sun, 10 Nov 2024 20:44:23 +0000
Message-ID: <355062.patch.1b7aa1c39a92@nixpkgs.nixlore.dev>
In-Reply-To: <355062@nixpkgs.nixlore.dev>
References: <355062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355062/commits/1b7aa1c39a9252741afa3dcf0f6c347442800608
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 73ccad6714df..229352055f6a 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -293,6 +293,9 @@
 - The `mautrix-signal` module was adapted to incorporate the configuration changes that resulted from the update to the mautrix bridgev2 architecture. Pre-0.7.0 configurations should continue to work.
   In case you want to update your configuration, make sure to check the NixOS manual.
 
+- `cargo-tauri` has been updated to major version 2. Please review [the migration guide](https://tauri.app/start/migrate/from-tauri-1/).
+  v1 of `cargo-tauri` is still available as `cargo-tauri_1`, but will be removed in future releases.
+
 - The nvidia driver no longer defaults to the proprietary driver starting with version 560. You will need to manually set `hardware.nvidia.open` to select the proprietary or open driver.
 
 - `postgresql` no longer accepts the `enableSystemd` override. Use `systemdSupport` instead.
