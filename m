From: "Semnodime" <Semnodime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpexs: 18.4.1 -> 20.1.0
Date: Thu, 01 Aug 2024 16:50:15 +0000
Message-ID: <331554.patch.4bc976760807@nixpkgs.nixlore.dev>
In-Reply-To: <331554@nixpkgs.nixlore.dev>
References: <331554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331554/commits/4bc97676080706585de8cdefc3da32f574dc2306
X-GitHub-Login: Semnodime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jpexs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/jpexs/default.nix b/pkgs/development/tools/jpexs/default.nix
index f9ba57b10e8b..f5c3bf79842c 100644
--- a/pkgs/development/tools/jpexs/default.nix
+++ b/pkgs/development/tools/jpexs/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jpexs";
-  version = "18.4.1";
+  version = "20.1.0";
 
   src = fetchzip {
     url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip";
-    sha256 = "sha256-aaEL3xJZkFw78zo3IyauWJM9kOo0rJTUSKmWsv9xQZ8=";
+    hash = "sha256-ytGtylhyNSdKfuPclZRJasOb/cskW65hMd4NM/q+/Ko=";
     stripRoot = false;
   };
 
