From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elektroid: 3.1 -> 3.2.3
Date: Thu, 01 May 2025 15:11:35 +0000
Message-ID: <403339.patch.1dc8e1d594d6@nixpkgs.nixlore.dev>
In-Reply-To: <403339@nixpkgs.nixlore.dev>
References: <403339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403339/commits/1dc8e1d594d65ecb66ff80cde9c888d06ea76f24
X-GitHub-Login: ilya-epifanov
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
