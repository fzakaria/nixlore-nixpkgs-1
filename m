From: "Pablo Andres Dealbera" <dealberapablo07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] firefox-mobile-update: update sha256 to hash to align with current Nix standards.
Date: Sun, 22 Jun 2025 05:42:02 +0000
Message-ID: <418920.patch.f8663d90eb6d@nixpkgs.nixlore.dev>
In-Reply-To: <418920@nixpkgs.nixlore.dev>
References: <418920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418920/commits/f8663d90eb6d609fc13d412fbd271e9915b6adb8
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/mobile-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/mobile-config.nix b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
index 859a663b3b3a..7d302a9f64d2 100644
--- a/pkgs/applications/networking/browsers/firefox/mobile-config.nix
+++ b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
@@ -10,7 +10,7 @@ let
     owner = "postmarketOS";
     repo = "mobile-config-firefox";
     rev = "3fbea365e9ea7bcd317d5d4ef7723f994bbdc381";
-    sha256 = "sha256-pgDMXnEdQg7d1lfGym4V+tsi6JAMgMVGI5ozSu0j0og=";
+    hash = "sha256-pgDMXnEdQg7d1lfGym4V+tsi6JAMgMVGI5ozSu0j0og=";
   };
   mobileConfigDir = runCommand "mobile-config-firefox" { } ''
     mkdir -p $out/mobile-config-firefox/{common,userChrome,userContent}
