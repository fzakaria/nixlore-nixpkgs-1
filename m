From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams: create apm
Date: Fri, 07 Mar 2025 14:50:19 +0000
Message-ID: <387925.patch.59d4cea6c1ab@nixpkgs.nixlore.dev>
In-Reply-To: <387925@nixpkgs.nixlore.dev>
References: <387925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387925/commits/59d4cea6c1ab2fe2556c8737d53ac8df9858c98a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other members will be added with future PRs, when they add themselves to
the maintainer-list.
---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index dddc736d2bee..44aa03a4b1a1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -58,6 +58,15 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  apm = {
+    scope = "Team for packages maintained by employees of Akademie für Pflegeberufe und Management GmbH.";
+    shortName = "apm employees";
+    # Edits to this list should only be done by an already existing member.
+    members = [
+      wolfgangwalther
+    ];
+  };
+
   bazel = {
     members = [
       mboes
