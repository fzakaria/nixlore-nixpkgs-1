From: "Quinn Edenfield" <125415641+quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Apply suggestions from code review
Date: Fri, 20 Dec 2024 23:13:06 +0000
Message-ID: <366956.patch.45cc8ed2eb62@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956/commits/45cc8ed2eb625c824773e44a1ef82a9de5f7b055
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/by-name/th/thorium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
index 319c11810640..51f31ff198ab 100644
--- a/pkgs/by-name/th/thorium/package.nix
+++ b/pkgs/by-name/th/thorium/package.nix
@@ -6,10 +6,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "thorium";
-  version = "M126.0.6478.231";
+  version = "126.0.6478.231";
 
   src = fetchurl {
-    url = "https://github.com/Alex313031/Thorium-MacOS/releases/download/M126.0.6478.231/Thorium_MacOS_ARM64.dmg";
+    url = "https://github.com/Alex313031/Thorium-MacOS/releases/download/M${finalAttrs.version}/Thorium_MacOS_ARM64.dmg";
     hash = "sha256-BBqkNbQ7QjCMfU8yQkiRqV3g9ipjco1XKxR7VYVWhig=";
   };
 
