From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2n-tls: 1.5.11 -> 1.5.14
Date: Sun, 02 Mar 2025 23:57:37 +0000
Message-ID: <386510.patch.fa70f0ae43ae@nixpkgs.nixlore.dev>
In-Reply-To: <386510@nixpkgs.nixlore.dev>
References: <386510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386510/commits/fa70f0ae43aea5fa66c3e80fee26ec2d8b95c6fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 283415040952..e118bcf07fd9 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.5.11";
+  version = "1.5.14";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     rev = "v${version}";
-    hash = "sha256-3eh4+y3XyO2sUfPhkOeF5fKgakFz9f4zLceYqklEYBw=";
+    hash = "sha256-rWV3d5Az9g0uInH2mDgmfuzzBvOg7ZPMrRWbYBzUm6w=";
   };
 
   nativeBuildInputs = [ cmake ];
