From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: update meta.homepage
Date: Tue, 20 May 2025 06:36:01 +0000
Message-ID: <408955.patch.d747d7ac39e7@nixpkgs.nixlore.dev>
In-Reply-To: <408955@nixpkgs.nixlore.dev>
References: <408955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408955/commits/d747d7ac39e7a074d732aff3727482772101a6ea
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Old URL now returns 404 Not Found
- Official documentation was updated in https://github.com/cloudflare/cloudflare-docs/commit/053f89d2b797c67094a025066625794ea189b039
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index c3b2ab00ca05..989f0e98cb49 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -146,7 +146,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Replaces the connection between your device and the Internet with a modern, optimized, protocol";
-    homepage = "https://pkg.cloudflareclient.com/packages/cloudflare-warp";
+    homepage = "https://pkg.cloudflareclient.com/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     mainProgram = "warp-cli";
