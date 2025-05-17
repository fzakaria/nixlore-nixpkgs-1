From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dd_rescue: 1.99.8 -> 1.99.21
Date: Sat, 17 May 2025 12:02:54 +0000
Message-ID: <407909.patch.e9b53bec0054@nixpkgs.nixlore.dev>
In-Reply-To: <407909@nixpkgs.nixlore.dev>
References: <407909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407909/commits/e9b53bec00542cce04a0b16f5f739d97f165b61a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 4fdf69a9253f06db397b50f1ff5a23aebb0a5e3b)
---
 pkgs/by-name/dd/dd_rescue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/dd_rescue/package.nix b/pkgs/by-name/dd/dd_rescue/package.nix
index 78e35bec6748..108dbab34865 100644
--- a/pkgs/by-name/dd/dd_rescue/package.nix
+++ b/pkgs/by-name/dd/dd_rescue/package.nix
@@ -6,11 +6,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.99.8";
+  version = "1.99.21";
   pname = "dd_rescue";
 
   src = fetchurl {
-    sha256 = "1gbxm8gr9sx5g1q9dycs21hkxikcy97q09lp1lvs59pnd9qpdnwh";
+    hash = "sha256-YB3gyUX/8dsFfIbGUWX5rvRuIa2q9E4LOCtEOz+z/bk=";
     url = "http://www.garloff.de/kurt/linux/ddrescue/${pname}-${version}.tar.bz2";
   };
 
