From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] basalt-monado: use OpenCV's cxxdev output
Date: Wed, 25 Jun 2025 22:44:10 +0000
Message-ID: <420061.patch.64628a32df98@nixpkgs.nixlore.dev>
In-Reply-To: <420061@nixpkgs.nixlore.dev>
References: <420061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420061/commits/64628a32df988ce03dd848cef94f2f9db3719fc7
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 4c5f4394a9da37f060cf8b46121af0f2dae46061)
---
 pkgs/by-name/ba/basalt-monado/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
index e37b4f1289a0..7d950559d94b 100644
--- a/pkgs/by-name/ba/basalt-monado/package.nix
+++ b/pkgs/by-name/ba/basalt-monado/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
     libGL
     lz4
     magic-enum
-    opencv
+    opencv.cxxdev
     tbb
     xorg.libX11
   ];
