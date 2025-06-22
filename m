From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ddnet: 19.2 -> 19.2.1
Date: Sun, 22 Jun 2025 11:19:45 +0000
Message-ID: <418966.patch.ec6d3e45e5fd@nixpkgs.nixlore.dev>
In-Reply-To: <418966@nixpkgs.nixlore.dev>
References: <418966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418966/commits/ec6d3e45e5fde14e13ecb3fd72f24b694f334ce1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ddnet/ddnet@19.2...19.2-1

(cherry picked from commit 64722dd591f9b62fd5d69148511065699f06acc3)
---
 pkgs/by-name/dd/ddnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index 8f49b6b9e41c..d9627c40b351 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "19.2";
+  version = "19.2.1";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = "ddnet";
     tag = version;
-    hash = "sha256-7moxTdoUTOpAHDT0LNNG6ccHeXKxd6ND+GRcgchWVSI=";
+    hash = "sha256-0G0rVqkrIKjSGW7TF218TqakzJxiCzDipLGDzJvgdRg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
