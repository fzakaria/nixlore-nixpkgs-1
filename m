From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: 2.7.6 -> 2.8.0
Date: Thu, 30 May 2024 01:28:56 +0000
Message-ID: <315757.patch.2462a83fdd51@nixpkgs.nixlore.dev>
In-Reply-To: <315757@nixpkgs.nixlore.dev>
References: <315757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315757/commits/2462a83fdd518ca18499cda7358ba9e1ebc70f1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 73ab67366483..9f9b16b7eda8 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -8,7 +8,7 @@
 , stdenv
 }:
 let
-  version = "2.7.6";
+  version = "2.8.0";
   dist = fetchFromGitHub {
     owner = "caddyserver";
     repo = "dist";
@@ -24,10 +24,10 @@ buildGoModule {
     owner = "caddyserver";
     repo = "caddy";
     rev = "v${version}";
-    hash = "sha256-th0R3Q1nGT0q5PGOygtD1/CpJmrT5TYagrwQR4t/Fvg=";
+    hash = "sha256-5MDmsRx+d//gTMNVvWJdDzjBm1EUO1ve1v1nUF/Xugk=";
   };
 
-  vendorHash = "sha256-ebnSehuhbCY58ctM8IRVMfNxxbJBp6ht9cbuLdGFNek=";
+  vendorHash = "sha256-ga0Cfh7mnQitpJE3/TR9Gw5zhP8mK3BFRGAh/Re/z18=";
 
   subPackages = [ "cmd/caddy" ];
 
