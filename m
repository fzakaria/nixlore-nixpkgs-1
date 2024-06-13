From: "P." <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-casts: removed electron version pin
Date: Thu, 13 Jun 2024 14:27:56 +0000
Message-ID: <319570.patch.9e602770feb1@nixpkgs.nixlore.dev>
In-Reply-To: <319570@nixpkgs.nixlore.dev>
References: <319570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319570/commits/9e602770feb1e747340a37747cb4082f1b0b3868
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34e81a12718f..a79babb156d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6117,9 +6117,7 @@ with pkgs;
 
   pn = callPackage ../tools/text/pn { };
 
-  pocket-casts = callPackage ../applications/audio/pocket-casts {
-    electron = electron_27;
-  };
+  pocket-casts = callPackage ../applications/audio/pocket-casts { };
 
   portal = callPackage ../tools/misc/portal { };
 
