From: "Charlie Batten" <charlie.batten@microlise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Fix eigen url and hash
Date: Tue, 19 Nov 2024 16:49:45 +0000
Message-ID: <357331.patch.90f7225bbc52@nixpkgs.nixlore.dev>
In-Reply-To: <357331@nixpkgs.nixlore.dev>
References: <357331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357331/commits/90f7225bbc528068077ea678d68141351df492e5
X-GitHub-Login: cbat98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index cde616f41380..1f142828dbfe 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -53,9 +53,9 @@ let
   eigen = eigen.overrideAttrs (old: {
     name = "eigen-3.3.7";
     src = fetchurl {
-      url = "https://bitbucket.org/eigen/eigen/get/3.3.7.tar.gz";
+      url = "https://gitlab.com/libeigen/eigen/-/archive/3.3.7/eigen-3.3.7.tar.gz";
       name = "eigen-3.3.7.tar.gz";
-      sha256 = "1nnh0v82a5xibcjaph51mx06mxbllk77fvihnd5ba0kpl23yz13y";
+      sha256 = "sha256-1W+62Vq/mT+K9ghIRynj2H72Ed2FszgKi60dXLw3Olc=";
     };
     patches = [ ./include-dir.patch ];
   });
