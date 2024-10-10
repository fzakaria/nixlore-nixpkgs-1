From: =?utf-8?q?Florent_Ulv=C3=A9?= <florent.ulve@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] podlet: add mainteners
Date: Thu, 10 Oct 2024 18:45:03 +0000
Message-ID: <347782.patch.6f73b71e1a33@nixpkgs.nixlore.dev>
In-Reply-To: <347782@nixpkgs.nixlore.dev>
References: <347782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347782/commits/6f73b71e1a332b05398fe47d4bad582f51edc323
X-GitHub-Login: florentulve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 6 ++++++
 pkgs/by-name/po/podlet/package.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5b2f39708c7e..912b49b825c4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7107,6 +7107,12 @@
     githubId = 1149048;
     name = "Florent Ch.";
   };
+  florentulve = {
+    email = "florent.ulve@protonmail.com";
+    github = "florentulve";
+    githubId = 2817358;
+    name = "Florent Ulve";
+  };
   FlorianFranzen = {
     email = "Florian.Franzen@gmail.com";
     github = "FlorianFranzen";
diff --git a/pkgs/by-name/po/podlet/package.nix b/pkgs/by-name/po/podlet/package.nix
index 51c0983b2f9b..853980f183f3 100644
--- a/pkgs/by-name/po/podlet/package.nix
+++ b/pkgs/by-name/po/podlet/package.nix
@@ -13,11 +13,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-0V2DTpEjDgo+NQHw1d01g24zi6u1PxS4jB8LPfC6MP0=";
 
-  meta = {
+  meta = with lib; {
     description =
       "Podlet generates Podman Quadlet files from a Podman command, compose file, or existing object.";
     homepage = "https://github.com/containers/podlet";
     license = lib.licenses.mpl20;
-    maintainers = [ ];
+    maintainers = with maintainers; [ florentulve ];
   };
 }
