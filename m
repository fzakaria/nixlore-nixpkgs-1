From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] makemkv: alphabetize params
Date: Thu, 03 Oct 2024 18:37:47 +0000
Message-ID: <346220.patch.022df70a8915@nixpkgs.nixlore.dev>
In-Reply-To: <346220@nixpkgs.nixlore.dev>
References: <346220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346220/commits/022df70a89153e3536ab8aec66018461947870e7
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/makemkv/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
index cb568d07cbf3..e1a6162a8794 100644
--- a/pkgs/applications/video/makemkv/default.nix
+++ b/pkgs/applications/video/makemkv/default.nix
@@ -1,12 +1,12 @@
 {
-  lib,
-  mkDerivation,
-  fetchurl,
   autoPatchelfHook,
-  pkg-config,
   curl,
+  fetchurl,
   ffmpeg,
+  lib,
+  mkDerivation,
   openssl,
+  pkg-config,
   qtbase,
   zlib,
 
