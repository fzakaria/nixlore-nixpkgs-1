From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/doc/manual/release-notes/rl-2505.section.md
Date: Tue, 11 Mar 2025 13:42:17 +0000
Message-ID: <388978.patch.4e64bf159143@nixpkgs.nixlore.dev>
In-Reply-To: <388978@nixpkgs.nixlore.dev>
References: <388978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388978/commits/4e64bf159143b7f47ce7f13f6cbfa7b7d714c3ed
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 53afd77e7d76..7633697d570f 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -373,7 +373,7 @@
 
 - [`system.stateVersion`](#opt-system.stateVersion) is now validated and must be in the `"YY.MM"` format, ideally corresponding to a prior NixOS release.
 
-- `services.mysql` now supports easy cluster setup via `services.mysql.galeraCluster` option.
+- `services.mysql` now supports easy cluster setup via [`services.mysql.galeraCluster`](#opt-services.mysql.galeraCluster.enable) option.
 
   Example:
 
