From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvarlink: 23 -> 24
Date: Tue, 10 Dec 2024 16:59:15 +0000
Message-ID: <363979.patch.9a33d3639d79@nixpkgs.nixlore.dev>
In-Reply-To: <363979@nixpkgs.nixlore.dev>
References: <363979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363979/commits/9a33d3639d795247e84792701fb9270d2ed49bab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvarlink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvarlink/package.nix b/pkgs/by-name/li/libvarlink/package.nix
index 28a80052def8..fd672aec1e35 100644
--- a/pkgs/by-name/li/libvarlink/package.nix
+++ b/pkgs/by-name/li/libvarlink/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvarlink";
-  version = "23";
+  version = "24";
 
   src = fetchFromGitHub {
     owner = "varlink";
     repo = "libvarlink";
     rev = finalAttrs.version;
-    sha256 = "sha256-oUy9HhybNMjRBWoqqal1Mw8cC5RddgN4izxAl0cgnKE=";
+    sha256 = "sha256-/BWbbDFLxa1da5ewrt3DG/+096dZ+s6p8VdcRGDiEiU=";
   };
 
   nativeBuildInputs = [ meson ninja python3 ];
