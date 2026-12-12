From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav: homepage should be getgrav.org
Date: Sat, 12 Dec 2026 18:36:32 +0000
Message-ID: <601461.patch.e9d1907419be@nixpkgs.nixlore.dev>
In-Reply-To: <601461@nixpkgs.nixlore.dev>
References: <601461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601461/commits/e9d1907419beeab268d27b3fdd7377270c6f4ca2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb793d3f236f3ce79b3e3f648811afcc126212fd)
---
 pkgs/by-name/gr/grav/package.nix   | 2 +-
 pkgs/by-name/gr/grav_2/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav/package.nix b/pkgs/by-name/gr/grav/package.nix
index d44810de6a92..88baf5c8460f 100644
--- a/pkgs/by-name/gr/grav/package.nix
+++ b/pkgs/by-name/gr/grav/package.nix
@@ -35,7 +35,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "Fast, simple, and flexible, file-based web platform";
-    homepage = "https://getgrav.com";
+    homepage = "https://getgrav.org";
     maintainers = with lib.maintainers; [ rycee ];
     license = lib.licenses.mit;
     knownVulnerabilities = [
diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index be53174529dd..bdb771415c77 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -40,7 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Fast, simple, and flexible, file-based web platform";
-    homepage = "https://getgrav.com";
+    homepage = "https://getgrav.org";
     maintainers = with lib.maintainers; [ rycee ];
     license = lib.licenses.mit;
   };
