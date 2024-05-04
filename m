From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc(rl-24.11): zx v8 breaking changes
Date: Sat, 04 May 2024 21:44:54 +0000
Message-ID: <309121.patch.6fc5c63584ab@nixpkgs.nixlore.dev>
In-Reply-To: <309121@nixpkgs.nixlore.dev>
References: <309121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309121/commits/6fc5c63584ab71e042acbc74d09b828cf03504b7
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 28264b0b3429..51904352b3b7 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -30,6 +30,9 @@
   for `stateVersion` ≥ 24.11. (It was previously using SQLite for structured
   data and the filesystem for blobs).
 
+- `zx` was updated to v8, which introduces several breaking changes.
+  See the [v8 changelog](https://github.com/google/zx/releases/tag/8.0.0) for more information.
+
 - The `portunus` package and service do not support weak password hashes anymore.
   If you installed Portunus on NixOS 23.11 or earlier, upgrade to NixOS 24.05 first to get support for strong password hashing.
   Then, follow the instructions on the [upstream release notes](https://github.com/majewsky/portunus/releases/tag/v2.0.0) to upgrade all existing user accounts to strong password hashes.
