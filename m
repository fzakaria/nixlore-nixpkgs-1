From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] svt-av1-psy: update package source and homepage
Date: Thu, 13 Mar 2025 18:32:30 +0000
Message-ID: <389589.patch.c9b9ee38af3e@nixpkgs.nixlore.dev>
In-Reply-To: <389589@nixpkgs.nixlore.dev>
References: <389589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389589/commits/c9b9ee38af3e420035e2e14eb200bc1b4e9b6ee7
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream repository has changed owners.
---
 pkgs/by-name/sv/svt-av1-psy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
index 83e6254110ba..afca7e84edfe 100644
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psy/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.3.0";
 
   src = fetchFromGitHub {
-    owner = "gianni-rosato";
+    owner = "psy-ex";
     repo = "svt-av1-psy";
     tag = "v${finalAttrs.version}";
     hash = "sha256-qySrYZDwmoKf7oAQJlBSWInXeOceGSeL2Kc09SJ5Zs0=";
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "https://github.com/gianni-rosato/svt-av1-psy";
+    homepage = "https://github.com/psy-ex/svt-av1-psy";
     description = "Scalable Video Technology AV1 Encoder and Decoder";
 
     longDescription = ''
