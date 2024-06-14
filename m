From: "Florian Sanders" <florian.sanders@clever-cloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers/team-list: add clevercloud
Date: Fri, 14 Jun 2024 12:45:47 +0000
Message-ID: <319818.patch.d319f7c3d007@nixpkgs.nixlore.dev>
In-Reply-To: <319818@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818/commits/d319f7c3d00785453a7f6cfa037a24cdc4df78c7
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 26ed7fd6ef51..5a1e030353dc 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -141,6 +141,13 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  clevercloud = {
+    members = [ floriansanderscc ];
+    scope = "Maintain Clever Cloud related packages.";
+    shortName = "CleverCloud";
+    githubTeams = [ "CleverCloud" ];
+  };
+
   cloudposse = {
     members = [ dudymas ];
     scope = "Maintain atmos and applications made by the Cloud Posse team.";
