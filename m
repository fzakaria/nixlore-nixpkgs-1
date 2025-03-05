From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edukai: 4.0 -> 5.0
Date: Wed, 05 Mar 2025 23:15:40 +0000
Message-ID: <387437.patch.ae40213396fd@nixpkgs.nixlore.dev>
In-Reply-To: <387437@nixpkgs.nixlore.dev>
References: <387437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387437/commits/ae40213396fd6703095767c8364c7d8489ca8f22
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 992f37867062d8ffde722795fe65041ec81f10b4)
---
 pkgs/by-name/ed/edukai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edukai/package.nix b/pkgs/by-name/ed/edukai/package.nix
index 6abb9723f8ef..a1d6eb5c728a 100644
--- a/pkgs/by-name/ed/edukai/package.nix
+++ b/pkgs/by-name/ed/edukai/package.nix
@@ -6,12 +6,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "edukai";
-  version = "4.0";
+  version = "5.0";
 
   src = fetchzip {
     name = "${pname}-${version}";
-    url = "http://language.moe.gov.tw/001/Upload/Files/site_content/M0001/edukai-4.0.zip";
-    sha256 = "10m9srvbazvg9gc43943dc89rjzcfc8mm4lx9gb5hnplrn22zrcn";
+    url = "https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/edukai-${version}.zip";
+    sha256 = "sha256-3+w9n6GJQg9+HfHYukC7tlm4GVs8vEOO23hrLw6qjTY=";
   };
 
   installPhase = ''
