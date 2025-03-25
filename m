From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lf- back again
Date: Tue, 25 Mar 2025 00:12:34 +0000
Message-ID: <392918.patch.8067ad716d43@nixpkgs.nixlore.dev>
In-Reply-To: <392918@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918/commits/8067ad716d43800002f5afaebcb2182ecd546081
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
index 5dad44639448..d440e0f68f73 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13354,6 +13354,12 @@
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
index ae22f8eb2862..5691621873d7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -805,6 +805,7 @@ with lib.maintainers;
     members = [
       _9999years
       Gabriella439
+      lf-
     ];
     scope = "Group registry for packages maintained by Mercury";
     shortName = "Mercury Employees";
@@ -825,6 +826,8 @@ with lib.maintainers;
     members = [
       raitobezarius
       qyriad
+      _9999years
+      lf-
     ];
     scope = "Maintain the Lix package manager inside of Nixpkgs.";
     shortName = "Lix ecosystem";
