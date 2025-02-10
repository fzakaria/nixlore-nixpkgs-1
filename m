From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: include desktop-file-util to allow browser to open
Date: Mon, 10 Feb 2025 23:38:55 +0000
Message-ID: <381023.patch.5b56834dc5a5@nixpkgs.nixlore.dev>
In-Reply-To: <381023@nixpkgs.nixlore.dev>
References: <381023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381023/commits/5b56834dc5a52c2e81a4e2559db530a3c231bf1f
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index b476cbd63f49..d340ca8061c2 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -4,6 +4,7 @@
   autoPatchelfHook,
   versionCheckHook,
   copyDesktopItems,
+  desktop-file-utils,
   dbus,
   dpkg,
   fetchurl,
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
     versionCheckHook
     makeWrapper
     copyDesktopItems
+    desktop-file-utils
   ];
 
   buildInputs = [
