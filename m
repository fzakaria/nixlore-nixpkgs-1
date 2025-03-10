From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-jellyfin: 1.0.5 -> 1.0.6 (#385274)
Date: Mon, 10 Mar 2025 10:00:41 +0000
Message-ID: <388652.patch.bdd6a8c6ee4d@nixpkgs.nixlore.dev>
In-Reply-To: <388652@nixpkgs.nixlore.dev>
References: <388652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388652/commits/bdd6a8c6ee4d4e91715d90b90955913ab500ae44
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/jellyfin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
index 9a2e7fe34c7b..2fa97278fc96 100644
--- a/pkgs/applications/audio/mopidy/jellyfin.nix
+++ b/pkgs/applications/audio/mopidy/jellyfin.nix
@@ -7,12 +7,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mopidy-jellyfin";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchPypi {
     inherit version;
-    pname = "Mopidy-Jellyfin";
-    hash = "sha256-cZliraTxTAJ2dXaxttWI3x4wCkmEhEo33GTNtAYwgTc=";
+    pname = "mopidy_jellyfin";
+    hash = "sha256-IKCPypMuluR0+mMALp8lB1oB1pSw4rN4rOl/eKn+Qvo=";
   };
 
   propagatedBuildInputs = [
