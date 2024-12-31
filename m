From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-magnetar: 0-unstable-2024-08-31 -> 0-unstable-2024-12-29
Date: Tue, 31 Dec 2024 08:45:58 +0000
Message-ID: <369604.patch.efb58f120074@nixpkgs.nixlore.dev>
In-Reply-To: <369604@nixpkgs.nixlore.dev>
References: <369604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369604/commits/efb58f120074c2fd94dfbc368c55daa5282224e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-magnetar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-magnetar/package.nix b/pkgs/by-name/st/stardust-xr-magnetar/package.nix
index 5494dd52d49a..e6803e4da4a0 100644
--- a/pkgs/by-name/st/stardust-xr-magnetar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-magnetar/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "stardust-xr-magnetar";
-  version = "0-unstable-2024-08-31";
+  version = "0-unstable-2024-12-29";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "magnetar";
-    rev = "48064b84b71d27ceea00b5d2f19dcbf21d75f554";
-    hash = "sha256-x1yHf5ceCws4C8NuoB/+kHwZK09vnn4IOFgduhjl4O8=";
+    rev = "d00c5ecf0bcaf2b4382ec3b4f3373ea5b761ee7b";
+    hash = "sha256-2I6BRjw5t68OMc93cis4/qnyYT9OBYIr1S+ZF8LmFCc=";
   };
 
   cargoLock = {
