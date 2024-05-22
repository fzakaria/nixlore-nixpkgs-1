From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: 1.66.110 -> 1.66.113
Date: Wed, 22 May 2024 17:47:27 +0000
Message-ID: <313742.patch.85d53e583321@nixpkgs.nixlore.dev>
In-Reply-To: <313742@nixpkgs.nixlore.dev>
References: <313742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313742/commits/85d53e5833211482fcf9494fedef1c9a975e385c
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.brave.com/t/release-channel-1-66-113/549727
---
 .../networking/browsers/brave/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index acd1b4d8373f..2ea96c9d5d46 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -6,17 +6,17 @@ callPackage ./make-brave.nix (removeAttrs args [ "callPackage" ])
     if stdenv.isAarch64 then
       {
         pname = "brave";
-        version = "1.66.110";
-        url = "https://github.com/brave/brave-browser/releases/download/v1.66.110/brave-browser_1.66.110_arm64.deb";
-        hash = "sha256-yElWlzGdI+mopmPgXTABXncoufojHngRX88TCy3AE+E=";
+        version = "1.66.113";
+        url = "https://github.com/brave/brave-browser/releases/download/v1.66.113/brave-browser_1.66.113_arm64.deb";
+        hash = "sha256-ts4VgHSzii4dfFDPx2PsDk7chQSrIJCOdAULO1wBYoE=";
         platform = "aarch64-linux";
       }
     else if stdenv.isx86_64 then
       {
         pname = "brave";
-        version = "1.66.110";
-        url = "https://github.com/brave/brave-browser/releases/download/v1.66.110/brave-browser_1.66.110_amd64.deb";
-        hash = "sha256-2KtTI9QODfQR25YzXJMXJspuzCS11FpDx2L1B8DWmmc=";
+        version = "1.66.113";
+        url = "https://github.com/brave/brave-browser/releases/download/v1.66.113/brave-browser_1.66.113_amd64.deb";
+        hash = "sha256-jIPEZOoq63sQOgExHEjY/YsCuxE+LybSu2AOe9OykZA=";
         platform = "x86_64-linux";
       }
     else
