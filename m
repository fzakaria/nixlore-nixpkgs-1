From: "Ophestra Umiker" <contrib@ophivana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cldr-annotations: fix hash
Date: Wed, 04 Dec 2024 12:47:25 +0000
Message-ID: <361749.patch.f88a4010d273@nixpkgs.nixlore.dev>
In-Reply-To: <361749@nixpkgs.nixlore.dev>
References: <361749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361749/commits/f88a4010d273e71d9fe22a43f67e197d208dba78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be1689accecfb736990e9a3805e4096d5fa0b219)
---
 pkgs/by-name/cl/cldr-annotations/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cldr-annotations/package.nix b/pkgs/by-name/cl/cldr-annotations/package.nix
index 64c9a0793787..f393875eb390 100644
--- a/pkgs/by-name/cl/cldr-annotations/package.nix
+++ b/pkgs/by-name/cl/cldr-annotations/package.nix
@@ -7,7 +7,7 @@ stdenvNoCC.mkDerivation rec {
   src = fetchzip {
     url = "https://unicode.org/Public/cldr/${lib.versions.major version}/cldr-common-${version}.zip";
     stripRoot = false;
-    hash = "sha256-dXfbJTBlIg/+JXSrjdf8/iS4vHo7bt5YUwh+5dlsSiw=";
+    hash = "sha256-d8VjhE4k4QdlWNtUGcQf1jx7igBxziCwNpWx0ef4h8c=";
   };
 
   installPhase = ''
