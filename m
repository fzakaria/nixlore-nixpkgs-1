From: "SirBerg" <benno@boerg.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volanta: 1.10.11 -> 1.11.3
Date: Sat, 03 May 2025 09:52:32 +0000
Message-ID: <403857.patch.57392317be8c@nixpkgs.nixlore.dev>
In-Reply-To: <403857@nixpkgs.nixlore.dev>
References: <403857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403857/commits/57392317be8c668bf30d016414396ec1db41c9e3
X-GitHub-Login: SirBerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volanta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
index b0bef0f92861..389b78429b2a 100644
--- a/pkgs/by-name/vo/volanta/package.nix
+++ b/pkgs/by-name/vo/volanta/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "volanta";
-  version = "1.10.11";
+  version = "1.11.3";
   src = fetchurl {
-    url = "https://cdn.volanta.app/software/volanta-app/${version}-5495eec5/volanta-${version}.AppImage";
-    hash = "sha256-DvAtgLe8eWG9sqxPaZGsk0CZWZci124bu2IFDU5Y1BQ=";
+    url = "https://cdn.volanta.app/software/volanta-app/${version}-622dc10d/volanta-${version}.AppImage";
+    hash = "sha256-vplJEE+D2Yzr4fD//CdLRAYAKQp6a1RR0jZ1N46Q8xU=";
   };
   appImageContents = appimageTools.extract { inherit pname version src; };
 in
