From: "Dominic" <email@dwrege.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin: 133.0.3-1 -> 134.0-1
Date: Fri, 10 Jan 2025 15:07:55 +0000
Message-ID: <372676.patch.0032ae2010bc@nixpkgs.nixlore.dev>
In-Reply-To: <372676@nixpkgs.nixlore.dev>
References: <372676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372676/commits/0032ae2010bce9909f39fd23c55496ef999345ea
X-GitHub-Login: DominicWrege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
index e31c15b6fb28..6311ef341ebb 100644
--- a/pkgs/by-name/li/librewolf-bin/package.nix
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "librewolf-bin";
-  upstreamVersion = "133.0.3-1";
+  upstreamVersion = "134.0-1";
   version = lib.replaceStrings [ "-" ] [ "." ] upstreamVersion;
   src = fetchurl {
     url = "https://gitlab.com/api/v4/projects/24386000/packages/generic/librewolf/${upstreamVersion}/LibreWolf.x86_64.AppImage";
-    hash = "sha256-mQR1hvMcAiNI8Xhwqfy6oysJ29Dbu12RPZg8xN4zPyw=";
+    hash = "sha256-WlI0a2Sb59O6QGZ59vseTeDIkzyJd4/VIZ/qTFcLWm0=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
