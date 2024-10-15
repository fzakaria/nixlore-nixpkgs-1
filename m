From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rshim-user-space: 2.0.32 -> 2.0.38
Date: Tue, 15 Oct 2024 05:04:09 +0000
Message-ID: <348682.patch.f05aba606724@nixpkgs.nixlore.dev>
In-Reply-To: <348682@nixpkgs.nixlore.dev>
References: <348682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348682/commits/f05aba60672463cb938649d9d45bcd9d9605e312
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rshim-user-space/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/rshim-user-space/default.nix b/pkgs/tools/misc/rshim-user-space/default.nix
index 80d9b6adf516..3b4dac2dc13d 100644
--- a/pkgs/tools/misc/rshim-user-space/default.nix
+++ b/pkgs/tools/misc/rshim-user-space/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rshim-user-space";
-  version = "2.0.32";
+  version = "2.0.38";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = pname;
     rev = "rshim-${version}";
-    hash = "sha256-GF7cKIf72EYRBRb6d3IWONE7YJwohTLKF1RGdDMTG6c=";
+    hash = "sha256-u7NHtdBjtI81FSb6AizzF0Y+gTdu/4zUw8l5AZQJB4Y=";
   };
 
   nativeBuildInputs = [
