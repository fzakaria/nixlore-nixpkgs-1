From: "Oliver Geneser" <hello@geneser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36
Date: Sat, 15 Mar 2025 09:52:17 +0000
Message-ID: <390083.patch.fb48cfd047dc@nixpkgs.nixlore.dev>
In-Reply-To: <390083@nixpkgs.nixlore.dev>
References: <390083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390083/commits/fb48cfd047dc9054515a24425ca4515bf520f899
X-GitHub-Login: OliverGeneser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcp_wrappers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
index 1bfadfbf5ef2..7d5d8c293338 100644
--- a/pkgs/by-name/tc/tcp_wrappers/package.nix
+++ b/pkgs/by-name/tc/tcp_wrappers/package.nix
@@ -7,7 +7,7 @@
 
 let
   vanillaVersion = "7.6.q";
-  patchLevel = "33";
+  patchLevel = "36";
 in
 stdenv.mkDerivation rec {
   pname = "tcp-wrappers";
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   debian = fetchurl {
     url = "mirror://debian/pool/main/t/tcp-wrappers/tcp-wrappers_${version}.debian.tar.xz";
-    hash = "sha256-Lykjyu4hKDS/DqQ8JAFhKDffHrbJ9W1gjBKNpdaNRew=";
+    hash = "sha256-t5W+9XKwNR1ecH49fop3ses4Ga2bUIiV/x/JqCa2z6Q=";
   };
 
   prePatch = ''
