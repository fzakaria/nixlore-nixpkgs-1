From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elektroid: 3.2 -> 3.2.3
Date: Fri, 02 May 2025 07:33:27 +0000
Message-ID: <403566.patch.5b844c709550@nixpkgs.nixlore.dev>
In-Reply-To: <403566@nixpkgs.nixlore.dev>
References: <403566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403566/commits/5b844c709550fd55fcb80f2fa2f993b4f7129788
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elektroid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elektroid/package.nix b/pkgs/by-name/el/elektroid/package.nix
index c723f9e91923..0441e2a3f500 100644
--- a/pkgs/by-name/el/elektroid/package.nix
+++ b/pkgs/by-name/el/elektroid/package.nix
@@ -15,7 +15,7 @@
 }:
 
 let
-  version = "3.2";
+  version = "3.2.3";
 in
 stdenv.mkDerivation {
   inherit version;
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     owner = "dagargo";
     repo = "elektroid";
     rev = version;
-    hash = "sha256-8tKs0i1dkoLlk1a33n7+6eIXqjNu3PHUTznrEC/HPIM=";
+    hash = "sha256-gK6WQA0KenyksLLFHejCXDTpBm2uhJwn6/E4TXUdeJ8=";
   };
 
   nativeBuildInputs = [
