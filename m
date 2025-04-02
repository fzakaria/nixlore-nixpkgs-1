From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lf- back again
Date: Wed, 02 Apr 2025 20:13:55 +0000
Message-ID: <395584.patch.9fb4eb70cfe9@nixpkgs.nixlore.dev>
In-Reply-To: <395584@nixpkgs.nixlore.dev>
References: <395584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395584/commits/9fb4eb70cfe966dc75e014d21f6dc9b714cf1319
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For practical purposes it is useful to be on the list, especially given
I maintain nixpkgs things at work.

Also adds wiggles to the lix ping list since she's actively involved in
lix dev recently.
---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1c905067113e..369c7344f9f9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13545,6 +13545,12 @@
     githubId = 13804737;
     keys = [ { fingerprint = "7FE2 113A A08B 695A C8B8  DDE6 AE53 B4C2 E58E DD45"; } ];
   };
+  lf- = {
+    name = "Jade Lovelace";
+    github = "lf-";
+    githubId = 6652840;
+    matrix = "@jade_:matrix.org";
+  };
   lgbishop = {
     email = "lachlan.bishop@hotmail.com";
     github = "lgbishop";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d6555816ea74..e1df0e2714d7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -813,6 +813,7 @@ with lib.maintainers;
       _9999years
       Gabriella439
       curran
+      lf-
     ];
     scope = "Group registry for packages maintained by Mercury";
     shortName = "Mercury Employees";
@@ -836,6 +837,8 @@ with lib.maintainers;
     members = [
       raitobezarius
       qyriad
+      _9999years
+      lf-
     ];
     scope = "Maintain the Lix package manager inside of Nixpkgs.";
     shortName = "Lix ecosystem";
