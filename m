From: "Jake Cleary" <shout@jakecleary.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] raycast: add jakecleary (shout@jakecleary.net) as maintainer
Date: Sun, 03 Nov 2024 19:23:21 +0000
Message-ID: <353470.patch.e6f9f9d541f4@nixpkgs.nixlore.dev>
In-Reply-To: <353470@nixpkgs.nixlore.dev>
References: <353470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353470/commits/e6f9f9d541f4019abf8e984559d8a38807912b00
X-GitHub-Login: jakecleary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 7 +++++++
 pkgs/by-name/ra/raycast/package.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8c1b474b231b..a3a9d481dca5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9740,6 +9740,13 @@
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
