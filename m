From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] doc: note default value breaking change
Date: Tue, 07 May 2024 00:14:17 +0000
Message-ID: <309671.patch.64490e7d4d71@nixpkgs.nixlore.dev>
In-Reply-To: <309671@nixpkgs.nixlore.dev>
References: <309671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309671/commits/64490e7d4d71c71c7db4e60c9061bdbee08e11ed
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index e545bda2fba3..7a96781c7372 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -265,6 +265,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - `services.neo4j.allowUpgrade` was removed and no longer has any effect. Neo4j 5 supports automatic rolling upgrades.
 
+- The `mealie` package has had the default value of the `ALLOW_SIGNUPS` environment variable changed from `true` to `false` for improved security.
+
 - `unifiLTS`, `unifi5` and `unifi6` have been removed, as they require MongoDB versions which are end-of-life. All these versions can be upgraded to `unifi7` directly.
 
 - `mongodb-4_4` has been removed as it has reached end of life. Consequently, `unifi7` and `unifi8` now use MongoDB 5.0 by default.
