From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] teams: create a team for Musl libc
Date: Fri, 19 Jul 2024 02:41:20 +0000
Message-ID: <328327.patch.4e9001876645@nixpkgs.nixlore.dev>
In-Reply-To: <328327@nixpkgs.nixlore.dev>
References: <328327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328327/commits/4e9001876645a3d1f810c21f659945422ee94da2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5497412aa2b6..1f9721a89c42 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -733,6 +733,13 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  musl = {
+    members = [ ];
+    scope = "Maintain musl libc.";
+    shortName = "musl";
+    enableFeatureFreezePing = true;
+  };
+
   node = {
     members = [ winter ];
     scope = "Maintain Node.js runtimes and build tooling.";
