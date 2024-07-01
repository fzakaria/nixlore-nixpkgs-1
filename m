From: "Alex Jackson" <jaxsalex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update default.nix
Date: Mon, 01 Jul 2024 20:03:45 +0000
Message-ID: <323878.patch.39b4fb714e80@nixpkgs.nixlore.dev>
In-Reply-To: <323878@nixpkgs.nixlore.dev>
References: <323878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323878/commits/39b4fb714e80b0b551802d79424b698e87a33a95
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/development/embedded/edl/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/embedded/edl/default.nix b/pkgs/development/embedded/edl/default.nix
index 5f6e2815bcd8..23fbc7310ce0 100644
--- a/pkgs/development/embedded/edl/default.nix
+++ b/pkgs/development/embedded/edl/default.nix
@@ -37,7 +37,6 @@ python3Packages.buildPythonPackage {
 
   postInstall = ''
     mkdir -p $out/etc/udev/rules.d
-    cp $src/Drivers/50-android.rules $out/etc/udev/rules.d/50-android.rules
     cp $src/Drivers/51-edl.rules $out/etc/udev/rules.d/51-edl.rules
   '';
 
