From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unvanquished: 0.55.0 -> 0.55.3
Date: Fri, 02 May 2025 12:54:47 +0000
Message-ID: <403619.patch.b009eb243b01@nixpkgs.nixlore.dev>
In-Reply-To: <403619@nixpkgs.nixlore.dev>
References: <403619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403619/commits/b009eb243b01934ee059eca81fa6f128872524e2
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unvanquished/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index 0729b5f6b7f9..877f5d51d28c 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -34,7 +34,7 @@
 }:
 
 let
-  version = "0.55.0";
+  version = "0.55.3";
   binary-deps-version = "10";
 
   src = fetchFromGitHub {
@@ -42,7 +42,7 @@ let
     repo = "Unvanquished";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-4ONge+GnrpV/FHKuA66o7uK7jIygBYizZl8JAUr8x/0=";
+    hash = "sha256-wOFSPPEu7AGsEcqHG7xFWzFlYZRWAIvvfTj5FLZ3HFc=";
   };
 
   unvanquished-binary-deps = stdenv.mkDerivation rec {
@@ -121,7 +121,7 @@ let
     pname = "unvanquished-assets";
     inherit version src;
 
-    outputHash = "sha256-FDDhwBvmv4EvmSh5g6Cb0HYLuY9T++k7q8egxzo04J8=";
+    outputHash = "sha256-6v6NO4Ad4rMFziWAO9x22CHtm/nfOuT0ptBEVhCMqZo=";
     outputHashMode = "recursive";
 
     nativeBuildInputs = [
