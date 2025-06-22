From: "Pablo Andres Dealbera" <dealberapablo07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] firefox-mobile-update: update firefox mobile config to 4.6.0
Date: Sun, 22 Jun 2025 05:42:03 +0000
Message-ID: <418920.patch.f14130e82a1f@nixpkgs.nixlore.dev>
In-Reply-To: <418920@nixpkgs.nixlore.dev>
References: <418920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418920/commits/f14130e82a1f17570155c4aa2c6e794b09a7bf1b
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/mobile-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/mobile-config.nix b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
index 7d302a9f64d2..3d779233edf5 100644
--- a/pkgs/applications/networking/browsers/firefox/mobile-config.nix
+++ b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
@@ -9,7 +9,7 @@ let
   pkg = fetchFromGitLab {
     owner = "postmarketOS";
     repo = "mobile-config-firefox";
-    rev = "3fbea365e9ea7bcd317d5d4ef7723f994bbdc381";
+    rev = "4.6.0";
     hash = "sha256-pgDMXnEdQg7d1lfGym4V+tsi6JAMgMVGI5ozSu0j0og=";
   };
   mobileConfigDir = runCommand "mobile-config-firefox" { } ''
