From: "Dean Eckert" <dean.eckert@red-oak-consulting.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lmstudio: 0.2.20 -> 0.2.22
Date: Thu, 02 May 2024 21:16:04 +0000
Message-ID: <308621.patch.143636c5ce4d@nixpkgs.nixlore.dev>
In-Reply-To: <308621@nixpkgs.nixlore.dev>
References: <308621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308621/commits/143636c5ce4dbc5dfd0e7e980032f6f36b33629f
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index f10de00d1c9e..60abe70099c7 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -5,10 +5,10 @@
 
 let
   pname = "lmstudio";
-  version = "0.2.20";
+  version = "0.2.22";
   src = fetchurl {
     url = "https://releases.lmstudio.ai/linux/${version}/beta/LM_Studio-${version}.AppImage";
-    hash = "sha256-T92ZDqGvxJfBkAWsK8EgHdQZnLefK3gDP2vCTL8X+eM=";
+    hash = "sha256-hcV8wDhulFAxHDBDKicpEGovwcsn9RaIi/idUz+YzD8=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
