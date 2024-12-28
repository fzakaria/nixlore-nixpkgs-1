From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/65] teams: create Android team
Date: Sat, 28 Dec 2024 23:19:29 +0000
Message-ID: <368949.patch.4cdcd2ba31f8@nixpkgs.nixlore.dev>
In-Reply-To: <368949@nixpkgs.nixlore.dev>
References: <368949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368949/commits/4cdcd2ba31f816844a9555d1149b85e17f4ffb12
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have needed this for a while, especially as it relates to
coordinating Android repo updates.

Create it with the people who expressed interest in:
https://github.com/NixOS/nixpkgs/issues/359918
---
 maintainers/team-list.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 97f984849265..66c2440b0bdc 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -44,6 +44,19 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  android = {
+    members = [
+      numinit
+      hadilq
+      RossComputerGuy
+      adrian-gierakowski
+    ];
+    scope = "Maintain Android-related tooling in nixpkgs.";
+    githubTeams = [ "android" ];
+    shortName = "Android";
+    enableFeatureFreezePing = true;
+  };
+
   bazel = {
     members = [
       mboes
