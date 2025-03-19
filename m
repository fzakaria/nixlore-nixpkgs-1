From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.occivink.blacklistExtensions: 0-unstable-2024-01-11 -> 0-unstable-2025-03-09
Date: Wed, 19 Mar 2025 09:59:08 +0000
Message-ID: <391241.patch.9f3e45b253e9@nixpkgs.nixlore.dev>
In-Reply-To: <391241@nixpkgs.nixlore.dev>
References: <391241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391241/commits/9f3e45b253e96b4e040e036a5ef0494db9ead917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/occivink.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
index cadb4933e9b5..fabfefd3e03e 100644
--- a/pkgs/applications/video/mpv/scripts/occivink.nix
+++ b/pkgs/applications/video/mpv/scripts/occivink.nix
@@ -19,12 +19,12 @@ let
     let
       self = rec {
         pname = camelToKebab name;
-        version = "0-unstable-2024-01-11";
+        version = "0-unstable-2025-03-09";
         src = fetchFromGitHub {
           owner = "occivink";
           repo = "mpv-scripts";
-          rev = "d0390c8e802c2e888ff4a2e1d5e4fb040f855b89";
-          hash = "sha256-pc2aaO7lZaoYMEXv5M0WI7PtmqgkNbdtNiLZZwVzppM=";
+          rev = "65aa1da29570e9c21b49292725ec5dd719ab6bb4";
+          hash = "sha256-pca24cZY2ZNxkY1XP2T2WKo1UbD8gsGn+EskGH+CggE=";
         };
         passthru.updateScript = unstableGitUpdater { };
 
