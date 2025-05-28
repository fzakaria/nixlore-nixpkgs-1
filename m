From: "SirBerg" <benno@boerg.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volanta: 1.11.3 -> 1.12.0
Date: Wed, 28 May 2025 16:43:04 +0000
Message-ID: <411794.patch.d91a01067332@nixpkgs.nixlore.dev>
In-Reply-To: <411794@nixpkgs.nixlore.dev>
References: <411794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411794/commits/d91a010673321205c5cd56c856556156e176ec6f
X-GitHub-Login: SirBerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volanta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
index 389b78429b2a..361cc6d615c4 100644
--- a/pkgs/by-name/vo/volanta/package.nix
+++ b/pkgs/by-name/vo/volanta/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "volanta";
-  version = "1.11.3";
+  version = "1.12.0";
   src = fetchurl {
-    url = "https://cdn.volanta.app/software/volanta-app/${version}-622dc10d/volanta-${version}.AppImage";
-    hash = "sha256-vplJEE+D2Yzr4fD//CdLRAYAKQp6a1RR0jZ1N46Q8xU=";
+    url = "https://cdn.volanta.app/software/volanta-app/${version}-0e24f0ee/volanta-${version}.AppImage";
+    hash = "sha256-PwBnKR0oFMJtyPxpgDGlSDmcxY9wxhp2Un6mkRJIlfI=";
   };
   appImageContents = appimageTools.extract { inherit pname version src; };
 in
