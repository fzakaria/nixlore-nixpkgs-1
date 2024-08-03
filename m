From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] techmino: 0.17.17 -> 0.17.21
Date: Sat, 03 Aug 2024 21:49:22 +0000
Message-ID: <332085.patch.9c984efbec2c@nixpkgs.nixlore.dev>
In-Reply-To: <332085@nixpkgs.nixlore.dev>
References: <332085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332085/commits/9c984efbec2cbbc7ee0baf0c2b41a12cbe817915
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/techmino/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/techmino/package.nix b/pkgs/by-name/te/techmino/package.nix
index 638509cbe555..3d15feeb49fd 100644
--- a/pkgs/by-name/te/techmino/package.nix
+++ b/pkgs/by-name/te/techmino/package.nix
@@ -33,11 +33,11 @@ in
 
 stdenv.mkDerivation rec {
   inherit pname;
-  version = "0.17.17";
+  version = "0.17.21";
 
   src = fetchurl {
     url = "https://github.com/26F-Studio/Techmino/releases/download/v${version}/Techmino_Bare.love";
-    hash = "sha256-ExVdS2QXSRVMlRhrjD/Plo7fhQ3uUBHlwv6y91/S3uA=";
+    hash = "sha256-8gMIyNP1FS52LnbpQ+G9XNtK3rQruzkMDRz7Gk9LZcQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
