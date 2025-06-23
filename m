From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trafficserver: 9.2.10 -> 9.2.11
Date: Mon, 23 Jun 2025 19:34:03 +0000
Message-ID: <419353.patch.f6e9b9e991ee@nixpkgs.nixlore.dev>
In-Reply-To: <419353@nixpkgs.nixlore.dev>
References: <419353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419353/commits/f6e9b9e991ee5aae8c2c0739478491503df04dd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-31698 and CVE-2025-49763.
https://www.openwall.com/lists/oss-security/2025/06/17/7

Changes:
https://raw.githubusercontent.com/apache/trafficserver/refs/tags/9.2.11/CHANGELOG-9.2.11
(cherry picked from commit bd2a558f20ebd8a4cad9f108b0fce812e0c4521b)
---
 pkgs/by-name/tr/trafficserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trafficserver/package.nix b/pkgs/by-name/tr/trafficserver/package.nix
index d484013d18e7..baab96e51fef 100644
--- a/pkgs/by-name/tr/trafficserver/package.nix
+++ b/pkgs/by-name/tr/trafficserver/package.nix
@@ -48,11 +48,11 @@
 
 stdenv.mkDerivation rec {
   pname = "trafficserver";
-  version = "9.2.10";
+  version = "9.2.11";
 
   src = fetchzip {
     url = "mirror://apache/trafficserver/trafficserver-${version}.tar.bz2";
-    hash = "sha256-SS/xug6YwjGKjlZzuH/oqolrtYG03BER/52fCgBj/dw=";
+    hash = "sha256-WFABr7+JsUbQagLFK0OXZ20t4QCuYrozeaV4fKO/c2s=";
   };
 
   # NOTE: The upstream README indicates that flex is needed for some features,
