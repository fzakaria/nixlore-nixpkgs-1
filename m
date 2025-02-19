From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heptabase: 1.52.0 -> 1.53.0
Date: Wed, 19 Feb 2025 14:11:01 +0000
Message-ID: <383389.patch.3aab16c98b63@nixpkgs.nixlore.dev>
In-Reply-To: <383389@nixpkgs.nixlore.dev>
References: <383389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383389/commits/3aab16c98b6380cc8853f0803f0933480792c4bc
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heptabase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/heptabase/package.nix b/pkgs/by-name/he/heptabase/package.nix
index f3dd381b6c24..a72294e3a448 100644
--- a/pkgs/by-name/he/heptabase/package.nix
+++ b/pkgs/by-name/he/heptabase/package.nix
@@ -5,10 +5,10 @@
 }:
 let
   pname = "heptabase";
-  version = "1.52.0";
+  version = "1.53.0";
   src = fetchurl {
     url = "https://github.com/heptameta/project-meta/releases/download/v${version}/Heptabase-${version}.AppImage";
-    hash = "sha256-r0fpP50CIhEm+TOIWy9lsuM+uXZkjH7kAkfuH4RqHt0=";
+    hash = "sha256-GhtDPhHmvJahx6KgEr1OeI0SgQbAh37IQnCSJykItf8=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
