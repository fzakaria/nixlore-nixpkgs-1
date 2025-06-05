From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-play: 1.7.4 -> 1.7.5
Date: Thu, 05 Jun 2025 11:13:21 +0000
Message-ID: <414202.patch.1ea9874c9e4d@nixpkgs.nixlore.dev>
In-Reply-To: <414202@nixpkgs.nixlore.dev>
References: <414202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414202/commits/1ea9874c9e4dafddf6ecc8c194ed6e79b26cc718
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-play/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-play/package.nix b/pkgs/by-name/go/google-play/package.nix
index 1077cb5bfda4..ea2d659147b4 100644
--- a/pkgs/by-name/go/google-play/package.nix
+++ b/pkgs/by-name/go/google-play/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "google-play";
-  version = "1.7.4";
+  version = "1.7.5";
 
   src = fetchFromGitHub {
     owner = "UlyssesZh";
     repo = "google-play";
     tag = "v${version}";
-    hash = "sha256-Qv79fM59AQ+Y0OfWXKW1Jub07J5net3pP8ANm7CtB6A=";
+    hash = "sha256-CmNBE3SJhDyY77mjC56pl0aiyt4ZW6pEYTtOK3FXGhE=";
   };
 
   subPackages = [
@@ -21,7 +21,7 @@ buildGoModule rec {
     "internal/badging"
   ];
 
-  vendorHash = "sha256-+n08a22VEHjKUyk/XxTXBu9yYggSgIxCFx8PFtA2OCc=";
+  vendorHash = "sha256-q0p9+74qUSY2AAnagtM6d6PPEhM1HHF019QWxTemiIo=";
 
   passthru.updateScript = nix-update-script { };
 
