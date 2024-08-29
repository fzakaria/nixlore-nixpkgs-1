From: "ahydronous" <57762816+ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmp.nix: add release note mentioning `tmp` on `tmpfs` change
Date: Thu, 29 Aug 2024 13:18:20 +0000
Message-ID: <338181.patch.fae7a63804e6@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181/commits/fae7a63804e6f160cdac8c8a3a3748fea320641e
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index a3ed649fb21e..f657d1a2ae39 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -359,6 +359,9 @@
 - The `antennas` package and the `services.antennas` module have been
   removed as they only work with `tvheadend` (see above).
 
+- `/tmp` is now mounted on a `tmpfs`, which is more in-line with both the File Hierarchy Standard (FHS) and most distros.
+  - `nix-daemon` will be manually set to use `/var/tmp` on Linux, although this should ultimately be configured better by `nix` itself.
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
