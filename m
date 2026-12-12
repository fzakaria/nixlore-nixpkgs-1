From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-klipper-exporter: 0.16.0 -> 0.17.0
Date: Sat, 12 Dec 2026 00:00:16 +0000
Message-ID: <601090.patch.5a561f81414c@nixpkgs.nixlore.dev>
In-Reply-To: <601090@nixpkgs.nixlore.dev>
References: <601090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601090/commits/5a561f81414c53126260b2e3b12da4fc35ce3317
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-klipper-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix b/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
index 3f8b371e0b24..1ef45d38dd5c 100644
--- a/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "prometheus-klipper-exporter";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "scross01";
     repo = "prometheus-klipper-exporter";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gKI39j4YGWRbKAD79QzhLyueDK0yrDviffifQkpeZio=";
+    sha256 = "sha256-ZSr/GhPnBFkEvS3094oDhAv1zt808N019ZcVGf6yO/g=";
   };
 
-  vendorHash = "sha256-VebaCzdPGl0hOHRXvwZb4aDzXlDZ57v/QVYzuagvvOM=";
+  vendorHash = "sha256-7cNuFiCyv8pJc44+luXgzsfMDdEXyI7nEhg41Cp3XvA=";
 
   doCheck = true;
 
