From: "Bruno Bigras" <bruno@bigras.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/instant-messengers/keet/default.nix
Date: Wed, 01 May 2024 18:32:43 +0000
Message-ID: <308337.patch.ac2228989a84@nixpkgs.nixlore.dev>
In-Reply-To: <308337@nixpkgs.nixlore.dev>
References: <308337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308337/commits/ac2228989a84db313e5467de8b003735a6780719
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/instant-messengers/keet/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/keet/default.nix b/pkgs/applications/networking/instant-messengers/keet/default.nix
index ee315c50be59..c708d46d3a2e 100644
--- a/pkgs/applications/networking/instant-messengers/keet/default.nix
+++ b/pkgs/applications/networking/instant-messengers/keet/default.nix
@@ -10,7 +10,6 @@ let
   };
 
   appimageContents = appimageTools.extract {
-    name = "${pname}-${version}";
     inherit pname version;
     src = "${src}/Keet.AppImage";
   };
