From: "Jake Cleary" <shout@jakecleary.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] raycast: add jakecleary (shout@jakecleary.net) as maintainer
Date: Mon, 04 Nov 2024 15:55:24 +0000
Message-ID: <353663.patch.d7cfcf60b79f@nixpkgs.nixlore.dev>
In-Reply-To: <353663@nixpkgs.nixlore.dev>
References: <353663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353663/commits/d7cfcf60b79fb7190d4a9aeca0589e10b3f5cf1c
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6f9f9d541f4019abf8e984559d8a38807912b00)
---
 maintainers/maintainer-list.nix     | 7 +++++++
 pkgs/by-name/ra/raycast/package.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4107b3050cd0..e21013b803fc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8770,6 +8770,13 @@
     githubId = 2179419;
     name = "Arseniy Seroka";
   };
+  jakecleary = {
+    email = "shout@jakecleary.net";
+    github = "jakecleary";
+    githubId = 4572429;
+    name = "Jake Cleary";
+    keys = [ { fingerprint = "6192 E5CC 28B8 FA7E F5F3  775F 3726 5B1E 496C 92A2"; } ];
+  };
   jakedevs = {
     email = "work@jakedevs.net";
     github = "jakedevs";
diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 03003c5a4b43..794bae4acdfb 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -59,6 +59,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       lovesegfault
       stepbrobd
       donteatoreo
+      jakecleary
     ];
     platforms = [
       "aarch64-darwin"
