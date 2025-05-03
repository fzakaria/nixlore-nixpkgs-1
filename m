From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radiotray-ng: remove unused pcre dependency
Date: Sat, 03 May 2025 16:53:45 +0000
Message-ID: <403961.patch.df11274a694f@nixpkgs.nixlore.dev>
In-Reply-To: <403961@nixpkgs.nixlore.dev>
References: <403961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403961/commits/df11274a694f89df967afecbc5e0e0fd819e7e3e
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no mention of pcre in the entire history of the upstream repo, nor does it appear anywhere when building while removed. It is unused
---
 pkgs/applications/audio/radiotray-ng/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
index 439fa8e4a0dd..adaf0fc898fb 100644
--- a/pkgs/applications/audio/radiotray-ng/default.nix
+++ b/pkgs/applications/audio/radiotray-ng/default.nix
@@ -11,7 +11,6 @@
   boost,
   jsoncpp,
   libbsd,
-  pcre,
   # GUI/Desktop
   dbus,
   glibmm,
@@ -74,7 +73,6 @@ stdenv.mkDerivation rec {
       boost
       jsoncpp
       libbsd
-      pcre
       glibmm
       hicolor-icon-theme
       gsettings-desktop-schemas
