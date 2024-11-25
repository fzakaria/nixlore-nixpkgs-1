From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] shadps4: unpin Boost
Date: Mon, 25 Nov 2024 08:30:59 +0000
Message-ID: <358919.patch.0fc1b819ade1@nixpkgs.nixlore.dev>
In-Reply-To: <358919@nixpkgs.nixlore.dev>
References: <358919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358919/commits/0fc1b819ade1d87d4ae9ea36504ca46b23ea9c4a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 5484724d886e..58477d157638 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   alsa-lib,
-  boost184,
+  boost,
   cmake,
   cryptopp,
   glslang,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     alsa-lib
-    boost184
+    boost
     cryptopp
     glslang
     ffmpeg
