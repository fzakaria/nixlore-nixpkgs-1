From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests/lomiri-camera-app: Fix backported test
Date: Thu, 22 Aug 2024 17:02:39 +0000
Message-ID: <336579.patch.ec4dd6d79260@nixpkgs.nixlore.dev>
In-Reply-To: <336579@nixpkgs.nixlore.dev>
References: <336579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336579/commits/ec4dd6d792601e092d383d7f6e177c9a17239ac6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-camera-app.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-camera-app.nix b/nixos/tests/lomiri-camera-app.nix
index ccd53a37135b..2aaf1865a39a 100644
--- a/nixos/tests/lomiri-camera-app.nix
+++ b/nixos/tests/lomiri-camera-app.nix
@@ -35,7 +35,7 @@
       fonts = {
         packages = with pkgs; [
           # Intended font & helps with OCR
-          ubuntu-classic
+          ubuntu_font_family
         ];
       };
 
