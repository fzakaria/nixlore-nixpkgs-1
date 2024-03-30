From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] teams.llvm: add the github team
Date: Sat, 30 Mar 2024 07:59:47 +0000
Message-ID: <300189.patch.5681e00d6c48@nixpkgs.nixlore.dev>
In-Reply-To: <300189@nixpkgs.nixlore.dev>
References: <300189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300189/commits/5681e00d6c48d82d3a735efbae7818e9393ea576
X-GitHub-Login: dretyuiop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9389514fcba5..412cafb627d6 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -575,6 +575,9 @@ with lib.maintainers; {
       rrbutani
       sternenseemann
     ];
+    githubTeams = [
+      "llvm"
+    ];
     scope = "Maintain LLVM package sets and related packages";
     shortName = "LLVM";
     enableFeatureFreezePing = true;
