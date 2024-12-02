From: "eleanor-k" <me@eleanorkelley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/rl-2505: k3b is now Qt6
Date: Mon, 02 Dec 2024 01:36:55 +0000
Message-ID: <360934.patch.e53d9a293b51@nixpkgs.nixlore.dev>
In-Reply-To: <360934@nixpkgs.nixlore.dev>
References: <360934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360934/commits/e53d9a293b5176f211c4264410a6f0e0e26828d2
X-GitHub-Login: eleanor-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 83ec8b2de680..4d1603475492 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -35,6 +35,8 @@
     After you run ALTER EXTENSION, you must run [this SQL script](https://github.com/timescale/timescaledb-extras/blob/master/utils/2.15.X-fix_hypertable_foreign_keys.sql). For more details, see the following pull requests [#6797](https://github.com/timescale/timescaledb/pull/6797).
     PostgreSQL 13 is no longer supported in TimescaleDB v2.16.
 
+- `k3b` module now defaults to Qt6 (`kdePackages.k3b`). The `programs.k3b.package` option has been added to change this.
+
 - Support for CUDA 10 has been dropped, as announced in the 24.11 release notes.
 
 - `zammad` has had its support for MySQL removed, since it was never working correctly and is now deprecated upstream. Check the [migration guide](https://docs.zammad.org/en/latest/appendix/migrate-to-postgresql.html) for how to convert your database to PostgreSQL.
