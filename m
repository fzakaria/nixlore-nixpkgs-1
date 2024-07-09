From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers/team-list: add stridtech team
Date: Tue, 09 Jul 2024 21:05:50 +0000
Message-ID: <325937.patch.96dd9f90d9ea@nixpkgs.nixlore.dev>
In-Reply-To: <325937@nixpkgs.nixlore.dev>
References: <325937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325937/commits/96dd9f90d9ea4981b9e2279bb3d003d33482f3b5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: @ulrikstrid
---
 maintainers/team-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d5c7a218b4b5..f54d0f435249 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -922,6 +922,16 @@ with lib.maintainers;
     shortName = "Steam";
   };
 
+  stridtech = {
+    # Verify additions by approval of an already existing member of the team
+    members = [
+      superherointj
+      ulrikstrid
+    ];
+    scope = "Group registration for Strid Tech AB team members who collectively maintain packages";
+    shortName = "StridTech";
+  };
+
   systemd = {
     members = [ ];
     githubTeams = [ "systemd" ];
