From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remote-touchpad: 1.4.8 -> 1.5.0
Date: Wed, 19 Mar 2025 00:02:28 +0000
Message-ID: <391121.patch.65ae653d2365@nixpkgs.nixlore.dev>
In-Reply-To: <391121@nixpkgs.nixlore.dev>
References: <391121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391121/commits/65ae653d236535c7400193f8fe9fd164acc8f3f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remote-touchpad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/remote-touchpad/package.nix b/pkgs/by-name/re/remote-touchpad/package.nix
index 8f7db0223206..72c81bd39393 100644
--- a/pkgs/by-name/re/remote-touchpad/package.nix
+++ b/pkgs/by-name/re/remote-touchpad/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "remote-touchpad";
-  version = "1.4.8";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "unrud";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-C/qaLEYvIbl0XINsumAFLnsQgy+EDjoX446BJnuE6eQ=";
+    sha256 = "sha256-UZjbU9Ti5+IjcxIf+LDWlcqxb4kMIwa8zHmZDdZbnw8=";
   };
 
   buildInputs = [
@@ -27,7 +27,7 @@ buildGoModule rec {
   ];
   tags = [ "portal,x11" ];
 
-  vendorHash = "sha256-bt5KUgNDgWX7CVHvX5c0uYqoxGRDbGbae52+mpnBEZU=";
+  vendorHash = "sha256-4TJ9Nok1P3qze69KvrwFo5sMJ4nDYhDNuApsNlZLWCI=";
 
   meta = with lib; {
     description = "Control mouse and keyboard from the web browser of a smartphone";
