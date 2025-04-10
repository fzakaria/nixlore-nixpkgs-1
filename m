From: =?utf-8?q?Philip_D=C3=BCe?= <42211220+nanophilip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] edusong: 1.0 -> 4.0
Date: Thu, 10 Apr 2025 02:55:35 +0000
Message-ID: <397569.patch.a3f44100d4db@nixpkgs.nixlore.dev>
In-Reply-To: <397569@nixpkgs.nixlore.dev>
References: <397569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397569/commits/a3f44100d4dbbf84f1d481a705e0a23284394fe1
X-GitHub-Login: nanophilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edusong/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edusong/package.nix b/pkgs/by-name/ed/edusong/package.nix
index 4c9901f0c766..0f245190062e 100644
--- a/pkgs/by-name/ed/edusong/package.nix
+++ b/pkgs/by-name/ed/edusong/package.nix
@@ -6,12 +6,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "edusong";
-  version = "1.0"; # The upstream doesn't provide the version
+  version = "4.0";
 
   src = fetchzip {
     name = "${pname}-${version}";
     url = "https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/eduSong_Unicode.zip";
-    hash = "sha256-pIG1EbFGf2O2AzM4+HCCvGPodBBwUt7ozpb+BpPk5Kw=";
+    hash = "sha256-W7/lRS7aUpAevveaqKpmkjHnYzEXhr/CGlMOyfz5K1k=";
   };
 
   installPhase = ''
