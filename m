From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerrit: 3.10.5 -> 3.10.6
Date: Wed, 07 May 2025 15:50:51 +0000
Message-ID: <404959.patch.068e2247d4e5@nixpkgs.nixlore.dev>
In-Reply-To: <404959@nixpkgs.nixlore.dev>
References: <404959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404959/commits/068e2247d4e51dbb4278966057b622b16d9a94fc
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index 36989608a45b..f059bc2274bc 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gerrit";
-  version = "3.10.5";
+  version = "3.10.6";
 
   src = fetchurl {
     url = "https://gerrit-releases.storage.googleapis.com/gerrit-${version}.war";
-    hash = "sha256-/8WXuYo0TSPnCd8X2nn2osxrahcAKDMuagVKg476AxE=";
+    hash = "sha256-2JP01hVN6btgtFTBExRz+SInRJDGCj/i1dZCpD+CHc8=";
   };
 
   buildCommand = ''
