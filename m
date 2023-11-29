From: =?utf-8?q?Alejandro_S=C3=A1nchez_Medina?= <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update nixos/doc/manual/release-notes/rl-2311.section.md
Date: Wed, 29 Nov 2023 16:10:36 +0000
Message-ID: <270967.patch.cac88ff0f146@nixpkgs.nixlore.dev>
In-Reply-To: <270967@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967/commits/cac88ff0f1468986f4c2f127855cf2a58463a83b
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 nixos/doc/manual/release-notes/rl-2311.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 9281c5513de1..733acd96ac4a 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -774,7 +774,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   Migration may take some time, refer to the [changelog](https://docs.mattermost.com/install/self-managed-changelog.html#release-v8-1-extended-support-release)
   and [important upgrade notes](https://docs.mattermost.com/upgrade/important-upgrade-notes.html).
 
-- The `netdata` package disables cloud support by defaul nowt. To enable it use the `netdataCloud` package.
+- The `netdata` package disables cloud support by default now. To enable it use the `netdataCloud` package.
 
 - `networking.nftables` is no longer flushing all rulesets on every reload.
   Use `networking.nftables.flushRuleset = true;` to enable the previous behaviour.
