From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_u2f: 1.3.0 -> 1.3.1
Date: Wed, 15 Jan 2025 08:05:39 +0000
Message-ID: <373961.patch.d65dab5d4bb4@nixpkgs.nixlore.dev>
In-Reply-To: <373961@nixpkgs.nixlore.dev>
References: <373961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373961/commits/d65dab5d4bb4ff2571974c36b71314b7769332c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-23013.

Changes:
https://github.com/Yubico/pam-u2f/blob/pam_u2f-1.3.1/NEWS
(cherry picked from commit eed788913e86ef8946332aad5e2677d536754db9)
---
 pkgs/by-name/pa/pam_u2f/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pam_u2f/package.nix b/pkgs/by-name/pa/pam_u2f/package.nix
index 455592a99506..a3606d871278 100644
--- a/pkgs/by-name/pa/pam_u2f/package.nix
+++ b/pkgs/by-name/pa/pam_u2f/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pam_u2f";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchurl {
     url = "https://developers.yubico.com/pam-u2f/Releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-cjYMaHVIXrTfQJ2o+PUrF4k/BeTZmFKcI4gUSA4RUiA=";
+    hash = "sha256-mhNUmUf4RPazq2kdca+09vAKRdFl/tJ7AcZsB3UKk4c=";
   };
 
   nativeBuildInputs = [ pkg-config ];
