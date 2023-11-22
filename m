From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rl-2405: mention why Amazon AMIs were removed
Date: Wed, 22 Nov 2023 16:58:15 +0000
Message-ID: <269240.patch.655c97a5cd99@nixpkgs.nixlore.dev>
In-Reply-To: <269240@nixpkgs.nixlore.dev>
References: <269240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269240/commits/655c97a5cd99f9237b396aeb45f40e1e1f393598
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index e2f99c20cfc8..ca301141c186 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -8,7 +8,10 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `amazonImage`, `amazonImageZfs`, `amazonImageAutomaticSize` has been removed from nixpkgs, this means effectively that no AMI will be published
+  for this release by the release managers of 24.05 and further versions of NixOS. This has been done because our Amazon images receive actually very little
+  maintenance and it has became a burden for the release management community to try to get someone involved. To re-introduce them, consider reverting the PRs
+  and adding yourself as a maintainer and reaching out to the release management community.
 
 ## New Services {#sec-release-24.05-new-services}
 
