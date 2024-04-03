From: "algoatson" <142265437+algoatson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Anydesk to 6.3.1
Date: Wed, 03 Apr 2024 20:07:47 +0000
Message-ID: <301341.patch.bb8f9026d450@nixpkgs.nixlore.dev>
In-Reply-To: <301341@nixpkgs.nixlore.dev>
References: <301341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301341/commits/bb8f9026d450fc6cb48a5b078d86dda4a42b624e
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download link for anydesk 6.3.0, seems to be down need to switch to 6.3.1, changed the hash aswell to match the new version.
---
 pkgs/applications/networking/remote/anydesk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/anydesk/default.nix b/pkgs/applications/networking/remote/anydesk/default.nix
index 66b8f8d59bd8..e98ea8280a14 100644
--- a/pkgs/applications/networking/remote/anydesk/default.nix
+++ b/pkgs/applications/networking/remote/anydesk/default.nix
@@ -18,14 +18,14 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "anydesk";
-  version = "6.3.0";
+  version = "6.3.1";
 
   src = fetchurl {
     urls = [
       "https://download.anydesk.com/linux/${pname}-${version}-amd64.tar.gz"
       "https://download.anydesk.com/linux/generic-linux/${pname}-${version}-amd64.tar.gz"
     ];
-    hash = "sha256-seMzfTXOGa+TljgpmIsgFOis+79r0bWt+4vH3Nb+5FI=";
+    hash = "sha256-qVksva6+EfAQiOexP8NlDSCR5Ab2WGsuCG4BD87rlag=";
   };
 
   passthru = {
