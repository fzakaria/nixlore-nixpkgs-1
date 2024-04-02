From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wiremock: use stdenvNoCC
Date: Tue, 02 Apr 2024 12:07:44 +0000
Message-ID: <300932.patch.114975c18c7b@nixpkgs.nixlore.dev>
In-Reply-To: <300932@nixpkgs.nixlore.dev>
References: <300932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300932/commits/114975c18c7b9e3de05dc90d4798d6667eb07154
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiremock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiremock/package.nix b/pkgs/by-name/wi/wiremock/package.nix
index c6d44446ce9c..577c2582df97 100644
--- a/pkgs/by-name/wi/wiremock/package.nix
+++ b/pkgs/by-name/wi/wiremock/package.nix
@@ -4,11 +4,11 @@
   jre,
   lib,
   makeWrapper,
-  stdenv,
+  stdenvNoCC,
   testers,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wiremock";
   version = "3.5.2";
 
