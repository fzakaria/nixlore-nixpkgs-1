From: "Kimmo Suominen" <kimmo@suominen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcsh: 6.24.13 -> 6.24.14
Date: Tue, 26 Nov 2024 23:13:41 +0000
Message-ID: <359458.patch.ab97c856999e@nixpkgs.nixlore.dev>
In-Reply-To: <359458@nixpkgs.nixlore.dev>
References: <359458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359458/commits/ab97c856999eddc12221aaabd2ce7d3110e887e7
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcsh/package.nix b/pkgs/by-name/tc/tcsh/package.nix
index 1db0fb69e7e8..0e6f68df9020 100644
--- a/pkgs/by-name/tc/tcsh/package.nix
+++ b/pkgs/by-name/tc/tcsh/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcsh";
-  version = "6.24.13";
+  version = "6.24.14";
 
   src = fetchurl {
     url = "mirror://tcsh/tcsh-${finalAttrs.version}.tar.gz";
-    hash = "sha256-HpJ9UunIXRYr+YXyTRPGzO3pvriA2G/sSS7RVIClxxo=";
+    hash = "sha256-NogPJYpj/BH+cqZQmLWF68Ts3uJDiLjr7Jfmro5IUxg=";
   };
 
   strictDeps = true;
