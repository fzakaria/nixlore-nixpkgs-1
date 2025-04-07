From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-magnetar: 0-unstable-2024-12-29 -> 0-unstable-2025-04-03
Date: Mon, 07 Apr 2025 19:46:05 +0000
Message-ID: <396900.patch.64c692458084@nixpkgs.nixlore.dev>
In-Reply-To: <396900@nixpkgs.nixlore.dev>
References: <396900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396900/commits/64c692458084568d3b4d5f20ffa58688bd6129f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-magnetar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-magnetar/package.nix b/pkgs/by-name/st/stardust-xr-magnetar/package.nix
index a6a8584e3675..7b34b80c8a8c 100644
--- a/pkgs/by-name/st/stardust-xr-magnetar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-magnetar/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "stardust-xr-magnetar";
-  version = "0-unstable-2024-12-29";
+  version = "0-unstable-2025-04-03";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "magnetar";
-    rev = "d00c5ecf0bcaf2b4382ec3b4f3373ea5b761ee7b";
-    hash = "sha256-2I6BRjw5t68OMc93cis4/qnyYT9OBYIr1S+ZF8LmFCc=";
+    rev = "63ff648bb64c23023a0047ea3ff2c0b6b1fd3caf";
+    hash = "sha256-LRI3HKuOUfUb93mHB8DUpp0hvES+GbzsKAxpkLCLzKQ=";
   };
 
   useFetchCargoVendor = true;
