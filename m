From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: 1.67.134 -> 1.68.128
Date: Wed, 24 Jul 2024 17:41:40 +0000
Message-ID: <329705.patch.3020eba14cde@nixpkgs.nixlore.dev>
In-Reply-To: <329705@nixpkgs.nixlore.dev>
References: <329705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329705/commits/3020eba14cde53aa37363565e48ead946f3e3f41
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/brave/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index abb49edcc0dc..fd6a42c6eaa7 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -6,17 +6,17 @@ callPackage ./make-brave.nix (removeAttrs args [ "callPackage" ])
     if stdenv.isAarch64 then
       {
         pname = "brave";
-        version = "1.67.134";
-        url = "https://github.com/brave/brave-browser/releases/download/v1.67.134/brave-browser_1.67.134_arm64.deb";
-        hash = "sha256-5wa4y+3PlcrT+U7xiPjkXqhpFz1rC+wyH6q9blmjaCI=";
+        version = "1.68.128";
+        url = "https://github.com/brave/brave-browser/releases/download/v1.68.128/brave-browser_1.68.128_arm64.deb";
+        hash = "sha256-W5RKzuyKNP4KLKvXfD0zyqPUAGtNC1+OqLtlpEuj2so=";
         platform = "aarch64-linux";
       }
     else if stdenv.isx86_64 then
       {
         pname = "brave";
-        version = "1.67.134";
-        url = "https://github.com/brave/brave-browser/releases/download/v1.67.134/brave-browser_1.67.134_amd64.deb";
-        hash = "sha256-OJYPV3yJkqGh4OdX4lFZNrOxv33ysFQSTwYmlToXOq8=";
+        version = "1.68.128";
+        url = "https://github.com/brave/brave-browser/releases/download/v1.68.128/brave-browser_1.68.128_amd64.deb";
+        hash = "sha256-S4hwtqHANu8CuQ1S4Z1Lp4fJJqlkxq3bpzLEJAx+nSY=";
         platform = "x86_64-linux";
       }
     else
