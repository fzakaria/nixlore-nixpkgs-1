From: "Matt Snider" <matt.snider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdt-language-server: 1.26.0 -> 1.29.0
Date: Sun, 12 Nov 2023 18:56:30 +0000
Message-ID: <267090.patch.ab6443b78e66@nixpkgs.nixlore.dev>
In-Reply-To: <267090@nixpkgs.nixlore.dev>
References: <267090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267090/commits/ab6443b78e66cd90efba02d43328dbcd105cc9d2
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/jdt-language-server/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/language-servers/jdt-language-server/default.nix b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
index 3de28f65145f..003cd7205c5b 100644
--- a/pkgs/development/tools/language-servers/jdt-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation rec {
   pname = "jdt-language-server";
-  version = "1.26.0";
-  timestamp = "202307271613";
+  version = "1.29.0";
+  timestamp = "202310261436";
 
   src = fetchurl {
     url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
-    sha256 = "sha256-ul/l7jsqg5UofiSu8gzm4Xg0z46HcRfmyqysamiKbFM=";
+    sha256 = "sha256-hnmVAziT/+J2i/hf7n/08DAH/5RKO1dmPCxGYAbrR40=";
   };
 
   sourceRoot = ".";
