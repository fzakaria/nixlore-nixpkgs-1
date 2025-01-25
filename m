From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tensorman: unstable-2023-03-13 -> 0.1.0-unstable-2024-06-24
Date: Sat, 25 Jan 2025 11:47:21 +0000
Message-ID: <376670.patch.f29f875c88d0@nixpkgs.nixlore.dev>
In-Reply-To: <376670@nixpkgs.nixlore.dev>
References: <376670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376670/commits/f29f875c88d092bab04f421102d40453b2362242
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Untested, but required for fetchCargoVendor compatibility.
---
 pkgs/by-name/te/tensorman/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/tensorman/package.nix b/pkgs/by-name/te/tensorman/package.nix
index 03e372ac0b0d..d4ae5cba431f 100644
--- a/pkgs/by-name/te/tensorman/package.nix
+++ b/pkgs/by-name/te/tensorman/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "tensorman";
-  version = "unstable-2023-03-13";
+  version = "0.1.0-unstable-2024-06-24";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "tensorman";
-    rev = "b1125f71b55a8d9a4d674a62fa1e8868d40d0f0d";
-    hash = "sha256-WMX+nzNQTGeSUxOfMHo+U0ICYx8rttXpQrQClwU2zX8=";
+    rev = "24fa3b2bb06a29708162ee474a733e9a227b1778";
+    hash = "sha256-kI/dOw9JnhXmLqIgaljhRMc/SX35m7WQ9b6bQa6diZ0=";
   };
 
-  cargoHash = "sha256-y/AE2jTVetqBBExBlPEB0LwIVk+LjB2i0ZjijLPs9js=";
+  cargoHash = "sha256-nOccHmac6nYoS9LtJwg6CkA0nryDHR4DuMkVUmGNJ7M=";
 
   meta = with lib; {
     description = "Utility for easy management of Tensorflow containers";
