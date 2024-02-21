From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu: 73.2 -> 74.2
Date: Wed, 21 Feb 2024 23:41:50 +0000
Message-ID: <290509.patch.af63e5d21b2b@nixpkgs.nixlore.dev>
In-Reply-To: <290509@nixpkgs.nixlore.dev>
References: <290509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290509/commits/af63e5d21b2b69a581da994acc6680d1808f69e2
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://icu.unicode.org/download/74
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e38e2febac5a..235cf4d4d3e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21447,7 +21447,7 @@ with pkgs;
     icu74
   ;
 
-  icu = icu73;
+  icu = icu74;
 
   id3lib = callPackage ../development/libraries/id3lib { };
 
