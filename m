From: "macronova" <trivial@invariantspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Minor format
Date: Fri, 16 Aug 2024 00:53:54 +0000
Message-ID: <334984.patch.c7e0e9fabefe@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984/commits/c7e0e9fabefe229278d93744fb33a2a1fdd48f41
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index bcf74cb22808..76a9d19e28aa 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -93,7 +93,7 @@ let
         koi = self.callPackage ./third-party/koi { };
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kzones = self.callPackage ./third-party/kzones { };
-        wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin {};
+        wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
       }
     );
 in
