From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add godot team
Date: Fri, 02 May 2025 13:36:09 +0000
Message-ID: <403631.patch.c7f6d2618325@nixpkgs.nixlore.dev>
In-Reply-To: <403631@nixpkgs.nixlore.dev>
References: <403631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403631/commits/c7f6d26183256278e6476471104adc07762e2b2e
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index c35493850e35..174f1190cb3b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -472,6 +472,14 @@ with lib.maintainers;
     shortName = "gitlab";
   };
 
+  godot = {
+    members = [
+      corngood
+    ];
+    scope = "Maintainers of the godot packages";
+    shortName = "godot";
+  };
+
   golang = {
     members = [
       kalbasit
