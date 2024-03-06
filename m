From: "Erik Villarreal Gallardo" <evillareal@wattwin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fix hash
Date: Wed, 06 Mar 2024 22:42:19 +0000
Message-ID: <293885.patch.8714bf4c90b7@nixpkgs.nixlore.dev>
In-Reply-To: <293885@nixpkgs.nixlore.dev>
References: <293885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293885/commits/8714bf4c90b734c133a171d76a1e33ae6ae55502
X-GitHub-Login: LynxEko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nosqlbooster4mongo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nosqlbooster4mongo/package.nix b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
index 4deba6969364..6df79c00f4ce 100644
--- a/pkgs/by-name/no/nosqlbooster4mongo/package.nix
+++ b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
@@ -11,7 +11,7 @@ let
   version = "8.1.7";
   src = fetchurl {
     url = "https://s3.nosqlbooster.com/download/releasesv8/nosqlbooster4mongo-${version}.AppImage";
-    hash = "sha256-W1kODb52jOmjwW4sam1Uf284Z/OBClRMybVL/B8LEkw=";
+    hash = "sha256-+LJS3lqRPAIcCbGniLcxoL1yfRhlmn7S1OrWuedHufU=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 
