From: "Fionera" <fionera@fionera.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/monogon: init
Date: Thu, 26 Jun 2025 14:15:50 +0000
Message-ID: <420256.patch.2894595aa419@nixpkgs.nixlore.dev>
In-Reply-To: <420256@nixpkgs.nixlore.dev>
References: <420256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420256/commits/2894595aa419657ce63b17577d7575868e1cab16
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d2c113d2402a..335de34410f6 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -913,6 +913,15 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  monogon = {
+    members = [
+      fionera
+      lorenz
+    ];
+    scope = "Group registration for Monogon SE team members who collectively maintain packages.";
+    shortName = "Monogon SE";
+  };
+
   neovim = {
     members = [
       GaetanLepage
