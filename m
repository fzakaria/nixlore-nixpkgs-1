From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codux: 15.37.3 -> 15.39.1
Date: Thu, 12 Dec 2024 04:57:12 +0000
Message-ID: <364469.patch.4e4b9d075440@nixpkgs.nixlore.dev>
In-Reply-To: <364469@nixpkgs.nixlore.dev>
References: <364469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364469/commits/4e4b9d0754401dbf04ff77e6b156815b253de7da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codux/package.nix b/pkgs/by-name/co/codux/package.nix
index f932c66161de..1a600ae0e10a 100644
--- a/pkgs/by-name/co/codux/package.nix
+++ b/pkgs/by-name/co/codux/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "codux";
-  version = "15.37.3";
+  version = "15.39.1";
 
   src = fetchurl {
     url = "https://github.com/wixplosives/codux-versions/releases/download/${version}/Codux-${version}.x86_64.AppImage";
-    hash = "sha256-SY2UmagOKdqbeWd6a/cUO9t3l8qjUy755YrhOBu8oi0=";
+    hash = "sha256-H+be1k8ecOJf6awrLrzVfniyFMSzEUUrRXPiUEtIVrc=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
