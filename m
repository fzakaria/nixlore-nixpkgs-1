From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] teams: create the Xen Project Hypervisor Team
Date: Tue, 24 Sep 2024 22:08:00 +0000
Message-ID: <344314.patch.652427a9f3fc@nixpkgs.nixlore.dev>
In-Reply-To: <344314@nixpkgs.nixlore.dev>
References: <344314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344314/commits/652427a9f3fc8b8504a62e2a9cf0b406b4fa191f
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Co-authored-by: Hongbo <hehongbo@mail.com>
Co-authored-by: Rane <rane+nix@junkyard.systems>
Co-authored-by: Yaroslav Bolyukin <iam@lach.pw>
---
 maintainers/team-list.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e75a2850f2dc..546c944e0c53 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1022,6 +1022,19 @@ with lib.maintainers;
     shortName = "WDZ GmbH";
   };
 
+  xen = {
+    members = [
+      hehongbo
+      lach
+      rane
+      sigmasquadron
+    ];
+    scope = "Maintain the Xen Project Hypervisor and the related tooling ecosystem.";
+    shortName = "Xen Project Hypervisor";
+    enableFeatureFreezePing = true;
+    githubTeams = [ "xen-project" ];
+  };
+
   xfce = {
     members = [
       bobby285271
