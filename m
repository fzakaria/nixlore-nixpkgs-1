From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: include desktop-file-util to allow browser to open
Date: Fri, 14 Feb 2025 15:48:46 +0000
Message-ID: <382082.patch.82e05b88e529@nixpkgs.nixlore.dev>
In-Reply-To: <382082@nixpkgs.nixlore.dev>
References: <382082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382082/commits/82e05b88e52949523acf982aee156299fcd2bd9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b56834dc5a52c2e81a4e2559db530a3c231bf1f)
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index cc629fb850a0..0f88c18bb2f8 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -3,6 +3,7 @@
   lib,
   autoPatchelfHook,
   copyDesktopItems,
+  desktop-file-utils,
   dbus,
   dpkg,
   fetchurl,
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     autoPatchelfHook
     makeWrapper
     copyDesktopItems
+    desktop-file-utils
   ];
 
   buildInputs = [
