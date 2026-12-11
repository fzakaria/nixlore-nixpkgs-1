From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bilibili-tui: 1.1.0 -> 1.1.1
Date: Fri, 11 Dec 2026 22:17:44 +0000
Message-ID: <601057.patch.83e2c4eb492c@nixpkgs.nixlore.dev>
In-Reply-To: <601057@nixpkgs.nixlore.dev>
References: <601057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601057/commits/83e2c4eb492c62a65da130487514a887c60f0d0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
index 63e76a055d45..38ca15a543b8 100644
--- a/pkgs/by-name/bi/bilibili-tui/package.nix
+++ b/pkgs/by-name/bi/bilibili-tui/package.nix
@@ -16,17 +16,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bilibili-tui";
-  version = "1.1.0";
+  version = "1.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MareDevi";
     repo = "bilibili-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K9l+ScWACmlaWaQS1dDs9ia5lHVLZ/GssqttTyla91Q=";
+    hash = "sha256-FS2m/zqECDEiYnKMIqeugFrZKyLSPg83eUiHCr/114M=";
   };
 
-  cargoHash = "sha256-F5zxa4euSZUnLBNvtyct3aHKNyWTig9k7diNG52zEw0=";
+  cargoHash = "sha256-Z0m7qEM2AvJRL9TXmC7vDzYE9O0hLFbwwwry/MFBYUA=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
