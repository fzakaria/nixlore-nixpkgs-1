From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: 2.2.6 -> 3.0.0
Date: Sun, 22 Oct 2023 14:44:09 +0000
Message-ID: <262755.patch.0852b76df1fb@nixpkgs.nixlore.dev>
In-Reply-To: <262755@nixpkgs.nixlore.dev>
References: <262755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262755/commits/0852b76df1fbaa457cdefffc2fa9a1fde0ab148a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/cinny-desktop/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
index 2dbe74d3b34e..053a32764800 100644
--- a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
@@ -15,18 +15,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cinny-desktop";
-  version = "2.2.6";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny-desktop";
     rev = "v${version}";
-    hash = "sha256-RW6LeItIAHJk1e7qMa1MLIGb3jHvJ/KM8E9l1qR48w8=";
+    hash = "sha256-lG1EPBPO0Fr/1sXQ2RD7dXZnuOmntLeMJNENTnSCt5E=";
   };
 
   sourceRoot = "${src.name}/src-tauri";
 
-  cargoHash = "sha256-Iab/icQ9hFVh/o6egZVPa2zeKgO5WxzkluhRckcayvw=";
+  cargoHash = "sha256-27/JeQ1CeLRsN0Qct+/LcenSMaYgsD+JjRAFutz5IZw=";
 
   postPatch = ''
     substituteInPlace tauri.conf.json \
