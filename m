From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-gnutls: 4.0.0 -> 4.0.1
Date: Mon, 02 Dec 2024 13:36:30 +0000
Message-ID: <361088.patch.dc192ddb5bb0@nixpkgs.nixlore.dev>
In-Reply-To: <361088@nixpkgs.nixlore.dev>
References: <361088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361088/commits/dc192ddb5bb0d665468fe222925d2a2b6cf69677
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-gnutls/package.nix b/pkgs/by-name/gu/guile-gnutls/package.nix
index 952d2558d050..1737f5d3214a 100644
--- a/pkgs/by-name/gu/guile-gnutls/package.nix
+++ b/pkgs/by-name/gu/guile-gnutls/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "guile-gnutls";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchurl {
     url = "mirror://gnu/gnutls/guile-gnutls-${version}.tar.gz";
-    hash = "sha256-W0y5JgMgduw0a7XAvA0CMflo/g9WWRPMFpNLt5Ovsjk=";
+    hash = "sha256-AfC6O+qDe7RNyxs//M48Lr6IaZ0KO92sHYeeR1qXh+Q=";
   };
 
   strictDeps = true;
