From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitter-color-emoji: 15.0.2 -> 17.0.2
Date: Fri, 04 Jul 2025 23:23:33 +0000
Message-ID: <422552.patch.1303348e52d2@nixpkgs.nixlore.dev>
In-Reply-To: <422552@nixpkgs.nixlore.dev>
References: <422552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422552/commits/1303348e52d2d9579d3e677ded1776774e1957d1
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitter-color-emoji/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twitter-color-emoji/package.nix b/pkgs/by-name/tw/twitter-color-emoji/package.nix
index 6e49a942bf07..94a3972183a2 100644
--- a/pkgs/by-name/tw/twitter-color-emoji/package.nix
+++ b/pkgs/by-name/tw/twitter-color-emoji/package.nix
@@ -9,14 +9,14 @@
 }:
 
 let
-  version = "15.0.2";
+  version = "17.0.2";
 
   twemojiSrc = fetchFromGitHub {
-    name = "twemoji";
+    name = "twemoji-src";
     owner = "jdecked";
     repo = "twemoji";
     rev = "v${version}";
-    hash = "sha256-FLOqXDpSFyClBlG5u3IRL0EKeu1mckCfRizJh++IWxo=";
+    hash = "sha256-LeAIXrPzp6rmmrz4ixehaD4/U1i15NDR0wvYyFOjw0U=";
   };
 in
 stdenvNoCC.mkDerivation rec {
