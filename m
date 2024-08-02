From: "Felipe Silva" <git@felipeqq2.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc: 24.11: document `isync` version bump
Date: Fri, 02 Aug 2024 16:27:21 +0000
Message-ID: <331813.patch.442e5e1e722c@nixpkgs.nixlore.dev>
In-Reply-To: <331813@nixpkgs.nixlore.dev>
References: <331813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331813/commits/442e5e1e722ca2b4c684f2c29e48b1ca475eee83
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 32c3dc2f5428..6659fddf4cee 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -465,6 +465,8 @@
 - Minimal installer ISOs are no longer built on the small channel.
   Please obtain installer images from the full release channels.
 
+- The `isync` package has been updated to version `1.5.0`, which introduces some breaking changes. See the [compatibility concerns](https://sourceforge.net/projects/isync/files/isync/1.5.0/) for more details.
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
