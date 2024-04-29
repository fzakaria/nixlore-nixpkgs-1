From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoundio: 2.0.0 -> 2.0.1-7
Date: Mon, 29 Apr 2024 07:57:16 +0000
Message-ID: <307680.patch.6cc31b8122fe@nixpkgs.nixlore.dev>
In-Reply-To: <307680@nixpkgs.nixlore.dev>
References: <307680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307680/commits/6cc31b8122fe87fa003561d153b2df2af7845b32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsoundio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libsoundio/default.nix b/pkgs/development/libraries/libsoundio/default.nix
index 6dab2ea2c6f0..1b1ebe86b31b 100644
--- a/pkgs/development/libraries/libsoundio/default.nix
+++ b/pkgs/development/libraries/libsoundio/default.nix
@@ -10,14 +10,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.0.0";
+  version = "2.0.1-7";
   pname = "libsoundio";
 
   src = fetchFromGitHub {
     owner = "andrewrk";
     repo = "libsoundio";
     rev = version;
-    sha256 = "12l4rvaypv87vigdrmjz48d4d6sq4gfxf5asvnc4adyabxb73i4x";
+    sha256 = "sha256-JQ6TH6zf1wNb4al0v5MgcR12KQL6CKSVXbf1KKJevwA=";
   };
 
   nativeBuildInputs = [ cmake ];
