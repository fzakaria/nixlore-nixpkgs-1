From: "Kilgarragh" <126100118+Kilgarragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Update all-packages.nix to match corrected location of dm-media-converter
Date: Wed, 15 Jan 2025 03:03:05 +0000
Message-ID: <373921.patch.53013a72e745@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/53013a72e745c12c5aa20f4bbb40ec62e1185a14
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c70b1b0a66b0..ac1c263537f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3054,7 +3054,7 @@ with pkgs;
 
   diffutils = callPackage ../tools/text/diffutils { };
 
-  dm-media-converter = libsForQt5.callPackage ../applications/video/dm-media-converter { };
+  dm-media-converter = libsForQt5.callPackage ../by-name/dm/dm-media-converter { };
 
   dmd = callPackage ../by-name/dm/dmd/package.nix ({
     inherit (darwin.apple_sdk.frameworks) Foundation;
