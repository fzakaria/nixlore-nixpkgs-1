From: "Sam Parkinson" <sam@sam.today>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove unneeded change
Date: Sun, 08 Sep 2024 07:52:26 +0000
Message-ID: <340456.patch.6be66c0a2230@nixpkgs.nixlore.dev>
In-Reply-To: <340456@nixpkgs.nixlore.dev>
References: <340456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340456/commits/6be66c0a2230db329a98dd9d80bb07a7f98ac1bc
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261cffab4c6d..7deff9c7b8c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10192,10 +10192,6 @@ with pkgs;
       };
     };
 
-  mecab-ko-dic = callPackage ../by-name/me/mecab-ko-dic/package.nix { };
-
-  mecab-ko = callPackage ../by-name/me/mecab-ko/package.nix { };
-
   mediawiki = callPackage ../servers/web-apps/mediawiki { };
 
   mediawriter = callPackage ../tools/system/mediawriter { };
