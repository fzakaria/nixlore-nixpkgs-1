From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Apply suggestions from code review
Date: Sun, 10 Mar 2024 12:32:53 +0000
Message-ID: <294716.patch.4810c6e66e6e@nixpkgs.nixlore.dev>
In-Reply-To: <294716@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716/commits/4810c6e66e6e3355d9c7c1cdc5f2d6e3e4805935
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediasynclite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
index aed0f0c37a77..68c3631c2377 100644
--- a/pkgs/by-name/me/mediasynclite/package.nix
+++ b/pkgs/by-name/me/mediasynclite/package.nix
@@ -24,15 +24,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
    curl
-   openssl.dev
+   glib
+   gtk3
+   openssl
    jansson
   ];
 
   strictDeps = true;
 
   nativeBuildInputs = [
-   gtk3
-   glib
    gsettings-desktop-schemas
    pkg-config
    wrapGAppsHook3
