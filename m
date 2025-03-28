From: "hot burger" <33610620+hotburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lms: 3.64.0 -> 3.65.0
Date: Fri, 28 Mar 2025 23:22:20 +0000
Message-ID: <394138.patch.db816fe82fea@nixpkgs.nixlore.dev>
In-Reply-To: <394138@nixpkgs.nixlore.dev>
References: <394138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394138/commits/db816fe82fead4d6fe61c882ecbd4d9e46410268
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lms/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index 2e0e90e499c4..8cec68695abd 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -17,17 +17,18 @@
   libICE,
   stb,
   openssl,
+  xxHash,
 }:
 
 stdenv.mkDerivation rec {
   pname = "lms";
-  version = "3.64.0";
+  version = "3.65.0";
 
   src = fetchFromGitHub {
     owner = "epoupon";
     repo = "lms";
     rev = "v${version}";
-    hash = "sha256-+DSMqe1TNFCjZrfuhLggymno9OjYONc5ZweREgMsh60=";
+    hash = "sha256-H+ibj7eroIWti2Mxa+V5pzE1NE7b3H3/ThVIDqweWf8=";
   };
 
   strictDeps = true;
@@ -49,6 +50,7 @@ stdenv.mkDerivation rec {
     libICE
     stb
     openssl
+    xxHash
   ];
 
   postPatch = ''
