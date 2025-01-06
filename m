From: "Yasin Uslu" <nepjua@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustdesk: 1.3.1 -> 1.3.6
Date: Mon, 06 Jan 2025 11:55:59 +0000
Message-ID: <371408.patch.093bf19f01f7@nixpkgs.nixlore.dev>
In-Reply-To: <371408@nixpkgs.nixlore.dev>
References: <371408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371408/commits/093bf19f01f7980d1eb007d5be4d46de447a98e3
X-GitHub-Login: yasinuslu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index a1f5b2491020..a8b0827db0b9 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -37,13 +37,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rustdesk";
-  version = "1.3.1";
+  version = "1.3.6";
 
   src = fetchFromGitHub {
     owner = "rustdesk";
     repo = "rustdesk";
     rev = version;
-    hash = "sha256-PioaSdvgJ9oXC5DAbl+em7rxcGx1om9+sjCMdrvox90=";
+    hash = "sha256-Ia/Wy5DJAPijotfJrPfrG/hMN3rgrX9FDqkfvljiGcU=";
   };
 
   cargoLock = {
