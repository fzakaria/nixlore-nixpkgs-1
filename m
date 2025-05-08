From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inform6: 6.42-r7 -> 6.42-r8
Date: Thu, 08 May 2025 02:22:52 +0000
Message-ID: <405116.patch.4329380ce9d5@nixpkgs.nixlore.dev>
In-Reply-To: <405116@nixpkgs.nixlore.dev>
References: <405116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405116/commits/4329380ce9d586dad4c1dd2828a48a0b12287552
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inform6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inform6/package.nix b/pkgs/by-name/in/inform6/package.nix
index c6343550b04d..24e69caa231f 100644
--- a/pkgs/by-name/in/inform6/package.nix
+++ b/pkgs/by-name/in/inform6/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "inform6";
-  version = "6.42-r7";
+  version = "6.42-r8";
 
   src = fetchurl {
     url = "https://ifarchive.org/if-archive/infocom/compilers/inform6/source/inform-${version}.tar.gz";
-    sha256 = "sha256-Y7EmbOQ9s4kigVJfUWmdiV7wdkCE6HrWT4f3cgvQuzg=";
+    sha256 = "sha256-Co3XNcr0LDGeEYTxIFmqTsaKm4q5VpLpVsTNnJHUX8o=";
   };
 
   buildInputs = [ perl ];
