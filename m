From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] release-notes: removal of signald module and all signald-related packages
Date: Sun, 18 May 2025 19:45:50 +0000
Message-ID: <408483.patch.f357ba3e5397@nixpkgs.nixlore.dev>
In-Reply-To: <408483@nixpkgs.nixlore.dev>
References: <408483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408483/commits/f357ba3e53974eea7b7ea7960fb8ad2beb71a032
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3186b66d0aa2cf2bd162fb6e3685c216f7d56d4f)
---
 doc/release-notes/rl-2505.section.md              | 2 ++
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index afa4d0e3474e..254a095ed1d2 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -127,6 +127,8 @@
 
 - Default ICU version updated from 74 to 76
 
+- The packages `signald`, `signaldctl` and `purple-signald` have been dropped as they are unmaintained upstream and have been incompatible with the official Signal servers for a long while.
+
 - Apache Kafka was updated to `>= 4.0.0`. Please note that this is the first release which operates
   entirely without Apache ZooKeeper support, and all clusters need to be migrated to KRaft mode. See
   the [release announcement](https://kafka.apache.org/blog#apache_kafka_400_release_announcement)
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 2d3b6e0df80e..0d208ab2fb9c 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -306,6 +306,8 @@
 
 - `zammad` has had its support for MySQL removed, since it was never working correctly and is now deprecated upstream. Check the [migration guide](https://docs.zammad.org/en/latest/appendix/migrate-to-postgresql.html) for how to convert your database to PostgreSQL.
 
+- `services.signald` has been removed as `signald` is unmaintained upstream and has been incompatible to official Signal servers for a long while.
+
 - `tauon` 7.9.0+ when launched for the first time, migrates its database to a new schema that is not backwards compatible. Older versions will refuse to start at all with that database afterwards. If you need to still use older tauon versions, make sure to back up `~/.local/share/TauonMusicBox`.
 
 - `aws-workspaces` has dropped support for PCoiP networking.
