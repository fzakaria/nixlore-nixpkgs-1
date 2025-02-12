From: "Dominic" <email@dwrege.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-bin: 134.0.1-1 -> 135.0-1
Date: Wed, 12 Feb 2025 21:08:10 +0000
Message-ID: <381545.patch.7c4fead7aff0@nixpkgs.nixlore.dev>
In-Reply-To: <381545@nixpkgs.nixlore.dev>
References: <381545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381545/commits/7c4fead7aff0f53e70f8c6b3fb4a26aa2b006962
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0fc0a6201659c3bd67ef091dae293f56046ce2f)
---
 pkgs/by-name/li/librewolf-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
index 7aec7bd04c0d..7d3a23cd489b 100644
--- a/pkgs/by-name/li/librewolf-bin/package.nix
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "librewolf-bin";
-  upstreamVersion = "134.0.1-1";
+  upstreamVersion = "135.0-1";
   version = lib.replaceStrings [ "-" ] [ "." ] upstreamVersion;
   src = fetchurl {
     url = "https://gitlab.com/api/v4/projects/24386000/packages/generic/librewolf/${upstreamVersion}/LibreWolf.x86_64.AppImage";
-    hash = "sha256-AZSIHs8m0Y5CWE9C1MyQReOIxkrl3QvLhHx+n41hlIk=";
+    hash = "sha256-Qg4hc3bpJh3NFMUlq65K1fVtp6Slgtk2OjvcELp4aH8=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
