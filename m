From: "Kimmo Suominen" <kimmo@suominen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcsh: 6.24.14 -> 6.24.15
Date: Tue, 04 Feb 2025 19:52:00 +0000
Message-ID: <379403.patch.9d28b008ce1b@nixpkgs.nixlore.dev>
In-Reply-To: <379403@nixpkgs.nixlore.dev>
References: <379403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379403/commits/9d28b008ce1bf78c837f95800bcfaa0c935d5fee
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since 6.24.14:

 42. V6.24.15 - 2025-02-04

(Build fixes only.)

* Changes: https://github.com/tcsh-org/tcsh/blob/TCSH6_24_15/Fixes
* Diff: https://github.com/tcsh-org/tcsh/compare/TCSH6_24_14...TCSH6_24_15
---
 pkgs/by-name/tc/tcsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcsh/package.nix b/pkgs/by-name/tc/tcsh/package.nix
index 0e6f68df9020..e898b77efe4a 100644
--- a/pkgs/by-name/tc/tcsh/package.nix
+++ b/pkgs/by-name/tc/tcsh/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcsh";
-  version = "6.24.14";
+  version = "6.24.15";
 
   src = fetchurl {
     url = "mirror://tcsh/tcsh-${finalAttrs.version}.tar.gz";
-    hash = "sha256-NogPJYpj/BH+cqZQmLWF68Ts3uJDiLjr7Jfmro5IUxg=";
+    hash = "sha256-1NCypN8yD1elGORMNZ7za7z4XWT1FG0MuP80mE4NI/0=";
   };
 
   strictDeps = true;
