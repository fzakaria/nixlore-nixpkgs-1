From: "SirBerg" <benno@boerg.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volanta: 1.10.10 -> 1.10.11
Date: Sat, 08 Mar 2025 14:44:33 +0000
Message-ID: <388228.patch.6ab4bd5df211@nixpkgs.nixlore.dev>
In-Reply-To: <388228@nixpkgs.nixlore.dev>
References: <388228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388228/commits/6ab4bd5df2115b42fc3b546fa6298a1e0d4d30f2
X-GitHub-Login: SirBerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volanta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
index 2a180cec1553..b6433766642d 100644
--- a/pkgs/by-name/vo/volanta/package.nix
+++ b/pkgs/by-name/vo/volanta/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "volanta";
-  version = "1.10.10";
+  version = "1.10.11";
   src = fetchurl {
-    url = "https://cdn.volanta.app/software/volanta-app/${version}-a7ebf1c7/volanta-${version}.AppImage";
-    hash = "sha256-pdMPC3flJzguRYmS+xKiAXWQ4BKsD3N48S27djXDtuo=";
+    url = "https://cdn.volanta.app/software/volanta-app/${version}-5495eec5/volanta-${version}.AppImage";
+    hash = "sha256-DvAtgLe8eWG9sqxPaZGsk0CZWZci124bu2IFDU5Y1BQ=";
   };
   appImageContents = appimageTools.extract { inherit pname version src; };
 in
