From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsigrokdecode: 0.5.3-unstable-2023-10-23 -> 0.5.3-unstable-2024-10-01
Date: Thu, 02 Jan 2025 20:48:18 +0000
Message-ID: <370372.patch.7f4ac84a254a@nixpkgs.nixlore.dev>
In-Reply-To: <370372@nixpkgs.nixlore.dev>
References: <370372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370372/commits/7f4ac84a254a59d53dd67791523da9f83e947838
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsigrokdecode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsigrokdecode/package.nix b/pkgs/by-name/li/libsigrokdecode/package.nix
index 36eed358095b..a6f0c2645677 100644
--- a/pkgs/by-name/li/libsigrokdecode/package.nix
+++ b/pkgs/by-name/li/libsigrokdecode/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation rec {
   pname = "libsigrokdecode";
-  version = "0.5.3-unstable-2023-10-23";
+  version = "0.5.3-unstable-2024-10-01";
 
   src = fetchgit {
     url = "git://sigrok.org/libsigrokdecode";
-    rev = "0c35c5c5845d05e5f624c99d58af992d2f004446";
-    hash = "sha256-1kQB7uk2c+6Uriw+1o6brThDcBLoCdPV0MVWAha7ohk=";
+    rev = "71f451443029322d57376214c330b518efd84f88";
+    hash = "sha256-aW0llB/rziJxLW3OZU1VhxeM3MDWsaMVVgvDKZzdiIY=";
   };
 
   nativeBuildInputs = [
