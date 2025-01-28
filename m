From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: create Hyprland team
Date: Tue, 28 Jan 2025 14:55:57 +0000
Message-ID: <377573.patch.8277a1b6ab93@nixpkgs.nixlore.dev>
In-Reply-To: <377573@nixpkgs.nixlore.dev>
References: <377573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377573/commits/8277a1b6ab93ead464b563abd32c1df58e128cac
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/377569

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 maintainers/team-list.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4778365d5c9a..627d2bfe0857 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -521,6 +521,20 @@ with lib.maintainers;
     shortName = "Home Assistant";
   };
 
+  hyprland = {
+    members = [
+      donovanglover
+      fufexan
+      johnrtitor
+      khaneliman
+      NotAShelf
+    ];
+    githubTeams = [ "hyprland" ];
+    scope = "Maintain Hyprland compositor and ecosystem";
+    shortName = "Hyprland";
+    enableFeatureFreezePing = true;
+  };
+
   infisical = {
     members = [ akhilmhdh ];
     scope = "Maintain Infisical";
