From: "Alister Hood" <alister.hood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freeoffice: 2024.1218 -> 2024.1220
Date: Sun, 18 Aug 2024 17:01:03 +0000
Message-ID: <335639.patch.7156ded62e65@nixpkgs.nixlore.dev>
In-Reply-To: <335639@nixpkgs.nixlore.dev>
References: <335639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335639/commits/7156ded62e652064676659fa168acf1335c30006
X-GitHub-Login: AlisterH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/softmaker/freeoffice.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/softmaker/freeoffice.nix b/pkgs/applications/office/softmaker/freeoffice.nix
index 86afea5393a7..ebf3da79d8db 100644
--- a/pkgs/applications/office/softmaker/freeoffice.nix
+++ b/pkgs/applications/office/softmaker/freeoffice.nix
@@ -5,9 +5,9 @@
   # overridable. This is useful when the upstream archive was replaced
   # and nixpkgs is not in sync yet.
 , officeVersion ? {
-  version = "1218";
+  version = "1220";
   edition = "2024";
-  hash = "sha256-uHF90gFAlLSVSX+H9d6l9ZMecI+/ynFRl2Z1n3MHeNQ=";
+  hash = "sha256-F1Srm3/4UPifYls21MhjbpxSyLaT0gEVzEMQF0gIzi0=";
 }
 
 , ... } @ args:
