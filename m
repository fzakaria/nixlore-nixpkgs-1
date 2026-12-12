From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck: 1.70.1 -> 1.70.2
Date: Sat, 12 Dec 2026 10:06:02 +0000
Message-ID: <601231.patch.0c933049e380@nixpkgs.nixlore.dev>
In-Reply-To: <601231@nixpkgs.nixlore.dev>
References: <601231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601231/commits/0c933049e38060158cfa935b6578b64f91db11c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index dedaa496e6fa..d07c43376197 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "deck";
-  version = "1.70.1";
+  version = "1.70.2";
 
   src = fetchFromGitHub {
     owner = "Kong";
     repo = "deck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3HNweV7R8hN1Yvy+sjsyCilU7phGuSaTytM0Pr6ghxc=";
+    hash = "sha256-eQDkMnAg9JccPcyQjNVidN7LHg4ZAzmpfWReCf+K4rU=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
   ];
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-nt1vmEjHt+XFINcSGxyHgb7ljA9y26bqS1/ACWjBMEw=";
+  vendorHash = "sha256-s+Myezmm1nvnmxX8cz4Uv5IAK3TVN+L+Yi9EF6bsps0=";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd deck \
