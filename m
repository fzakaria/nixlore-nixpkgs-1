From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] touchegg: remove unused pcre dependency
Date: Thu, 29 May 2025 15:08:48 +0000
Message-ID: <412110.patch.5dce1034d63f@nixpkgs.nixlore.dev>
In-Reply-To: <412110@nixpkgs.nixlore.dev>
References: <412110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412110/commits/5dce1034d63feb8fbb63a7631805617af2346be1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/touchegg/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/to/touchegg/package.nix b/pkgs/by-name/to/touchegg/package.nix
index ceb7da0e9b52..60a777682b67 100644
--- a/pkgs/by-name/to/touchegg/package.nix
+++ b/pkgs/by-name/to/touchegg/package.nix
@@ -10,7 +10,6 @@
   cairo,
   xorg,
   gtk3-x11,
-  pcre,
   pkg-config,
   cmake,
   pantheon,
@@ -56,7 +55,6 @@ stdenv.mkDerivation rec {
       pugixml
       cairo
       gtk3-x11
-      pcre
     ]
     ++ (with xorg; [
       libX11
