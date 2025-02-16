From: "Adminy" <22717869+adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] formatting
Date: Sun, 16 Feb 2025 08:39:21 +0000
Message-ID: <382512.patch.825a12f18037@nixpkgs.nixlore.dev>
In-Reply-To: <382512@nixpkgs.nixlore.dev>
References: <382512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382512/commits/825a12f1803711466c297ecfe5d8c8b29f0f1cc4
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surrealdb/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index d072b61769ef..e9e40d9c0922 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -10,7 +10,8 @@
   surrealdb,
   darwin,
   protobuf,
-}: rustPlatform.buildRustPackage rec {
+}:
+rustPlatform.buildRustPackage rec {
   pname = "surrealdb";
   version = "2.2.0";
 
@@ -21,7 +22,7 @@
     hash = "sha256-gsIeoxSfbHHSdpPn6xAB/t5w3cLtpu6MjTuf5xsI6wI=";
   };
 
-	useFetchCargoVendor = true;
+  useFetchCargoVendor = true;
   cargoHash = "sha256-OXcQsDCiT3seMQhyKEKfC8pcd4MXwbql5+ZDGGkhPMI=";
 
   # error: linker `aarch64-linux-gnu-gcc` not found
