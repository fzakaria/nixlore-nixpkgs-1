From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Sun, 10 Mar 2024 12:32:54 +0000
Message-ID: <294716.patch.9ce7fed96c60@nixpkgs.nixlore.dev>
In-Reply-To: <294716@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716/commits/9ce7fed96c606aa55b2589b555bbd5703d46280f
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediasynclite/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
index 68c3631c2377..8496fda65e53 100644
--- a/pkgs/by-name/me/mediasynclite/package.nix
+++ b/pkgs/by-name/me/mediasynclite/package.nix
@@ -20,22 +20,22 @@ stdenv.mkDerivation rec {
     repo = "MediaSyncLiteLinux";
     rev = version;
     hash = "sha256-mS2e6zZutSEAr5gCS58t0Nzg8dCJgn/yoFMmbgnIM2I=";
-    };
+  };
 
   buildInputs = [
-   curl
-   glib
-   gtk3
-   openssl
-   jansson
+    curl
+    glib
+    gtk3
+    openssl
+    jansson
   ];
 
   strictDeps = true;
 
   nativeBuildInputs = [
-   gsettings-desktop-schemas
-   pkg-config
-   wrapGAppsHook3
+    gsettings-desktop-schemas
+    pkg-config
+    wrapGAppsHook3
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
