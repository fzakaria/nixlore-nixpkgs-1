From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams.steam: add - ref #289561
Date: Sat, 02 Mar 2024 16:23:50 +0000
Message-ID: <292817.patch.fc9de9a6f239@nixpkgs.nixlore.dev>
In-Reply-To: <292817@nixpkgs.nixlore.dev>
References: <292817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292817/commits/fc9de9a6f2396fccb7db25f7bff61cbcbc7990ed
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e3cbcfcd99c9..000b1300ac46 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -928,6 +928,18 @@ with lib.maintainers; {
     shortName = "Serokell employees";
   };
 
+  steam = {
+    members = [
+      atemu
+      eclairevoyant
+      jonringer
+      k900
+      mkg20001
+    ];
+    scope = "Maintain steam module and packages";
+    shortName = "Steam";
+  };
+
   systemd = {
     members = [ ];
     githubTeams = [
