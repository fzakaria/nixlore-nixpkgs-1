From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: 3.15.3 -> 3.16.2
Date: Mon, 10 Mar 2025 17:19:48 +0000
Message-ID: <388757.patch.dcfbcaf65333@nixpkgs.nixlore.dev>
In-Reply-To: <388757@nixpkgs.nixlore.dev>
References: <388757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388757/commits/dcfbcaf653335f6e1629437d953e9ff453e94d29
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nextcloud/desktop/releases/tag/v3.16.0
Changelog: https://github.com/nextcloud/desktop/releases/tag/v3.16.1
Changelog: https://github.com/nextcloud/desktop/releases/tag/v3.16.2
---
 pkgs/by-name/ne/nextcloud-client/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index b9de20df76ac..c0be15755c61 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -8,6 +8,7 @@
 , inotify-tools
 , kdePackages
 , libcloudproviders
+, libp11
 , librsvg
 , libsecret
 , openssl
@@ -21,7 +22,7 @@
 
 stdenv.mkDerivation rec {
   pname = "nextcloud-client";
-  version = "3.15.3";
+  version = "3.16.2";
 
   outputs = [ "out" "dev" ];
 
@@ -29,7 +30,7 @@ stdenv.mkDerivation rec {
     owner = "nextcloud-releases";
     repo = "desktop";
     tag = "v${version}";
-    hash = "sha256-48iqLd1S84ZElibdgwEXl3LZeYruo9r34LPn7BzYpdk=";
+    hash = "sha256-CBGvASIPN5xB2kgSDXg2vWpnsFBD3c3wudUAL6u64U8=";
   };
 
   patches = [
@@ -56,6 +57,7 @@ stdenv.mkDerivation rec {
     inotify-tools
     kdePackages.kio
     libcloudproviders
+    libp11
     libsecret
     openssl
     pcre
