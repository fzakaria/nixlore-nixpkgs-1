From: "JJ" <git@toki.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plasma6: mark dolphin + spectacle as optional packages
Date: Sat, 04 May 2024 21:55:36 +0000
Message-ID: <309127.patch.22a7de63547f@nixpkgs.nixlore.dev>
In-Reply-To: <309127@nixpkgs.nixlore.dev>
References: <309127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309127/commits/22a7de63547f38571243d9275f355db38df5699a
X-GitHub-Login: omentic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/plasma6.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 08507b4d370a..a1baf54024d6 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -135,14 +135,11 @@ in {
         ksystemstats
         libksysguard
 
-        spectacle
         systemsettings
         kcmutils
 
         # Gear
         baloo
-        dolphin
-        dolphin-plugins
         ffmpegthumbs
         kdegraphics-thumbnailers
         kde-inotify-survey
@@ -154,7 +151,6 @@ in {
         plasma-browser-integration
         konsole
         (lib.getBin qttools) # Expose qdbus in PATH
-
         ark
         elisa
         gwenview
@@ -162,6 +158,9 @@ in {
         kate
         khelpcenter
         print-manager
+        dolphin
+        dolphin-plugins
+        spectacle
       ];
     in
       requiredPackages
