From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] pwvucontrol: 0.4.5 -> 0.4.7
Date: Thu, 07 Nov 2024 12:23:49 +0000
Message-ID: <354218.patch.f7d3c110b32c@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/f7d3c110b32cfbbea78437a36e5b43d67d7d517f
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pwvucontrol/Cargo.lock  | 2 +-
 pkgs/applications/audio/pwvucontrol/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/pwvucontrol/Cargo.lock b/pkgs/applications/audio/pwvucontrol/Cargo.lock
index d3df103deeca..9047b639e3ce 100644
--- a/pkgs/applications/audio/pwvucontrol/Cargo.lock
+++ b/pkgs/applications/audio/pwvucontrol/Cargo.lock
@@ -880,7 +880,7 @@ dependencies = [
 
 [[package]]
 name = "pwvucontrol"
-version = "0.4.5"
+version = "0.4.7"
 dependencies = [
  "anyhow",
  "futures",
diff --git a/pkgs/applications/audio/pwvucontrol/default.nix b/pkgs/applications/audio/pwvucontrol/default.nix
index 2726f1bedcab..203315886168 100644
--- a/pkgs/applications/audio/pwvucontrol/default.nix
+++ b/pkgs/applications/audio/pwvucontrol/default.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pwvucontrol";
-  version = "0.4.5";
+  version = "0.4.7";
 
   src = fetchFromGitHub {
     owner = "saivert";
     repo = "pwvucontrol";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-s4sop1qmqPVOGX7erRfClUUcixNhi+wUY5MXSmv+zVk=";
+    hash = "sha256-v8xANTbaIPIAPoukP8rcVzM6NHNpS2Ej/nfdmg3Vgvg=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
