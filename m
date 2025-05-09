From: "Jonas Sander" <29028262+Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Revert "Add Changelog"
Date: Fri, 09 May 2025 15:00:21 +0000
Message-ID: <405610.patch.009e4ef1668a@nixpkgs.nixlore.dev>
In-Reply-To: <405610@nixpkgs.nixlore.dev>
References: <405610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405610/commits/009e4ef1668a19a1ef9caff6791767caf115f32b
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5d1fa6db603889c77f3c27fc9664fc8ea2033797.
---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 9fc61c5a4c52..453e0ed450bd 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -279,7 +279,7 @@
   As the `service.locate.localuser` option only applied when using findutil's `locate`, it has also been removed.
 
 - `services.paperless` now installs `paperless-manage` as a normal system package instead of creating a symlink in `/var/lib/paperless`.
-  It is now exposed as a read-only option via `services.paperless.manage`. `paperless-manage` now also changes to the appropriate user when being executed.
+  `paperless-manage` now also changes to the appropriate user when being executed.
 
 - The `gotenberg` package has been updated to 8.16.0, which brings breaking changes to the configuration from version 8.13.0. See the [upstream release notes](https://github.com/gotenberg/gotenberg/releases/tag/v8.13.0)
   for that release to get all the details. The `services.gotenberg` module has been updated appropriately to ensure your configuration is valid with this new release.
