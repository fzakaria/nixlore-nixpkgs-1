From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rpcs3: use OpenCV's cxxdev output
Date: Wed, 25 Jun 2025 22:44:13 +0000
Message-ID: <420061.patch.50d875badcd7@nixpkgs.nixlore.dev>
In-Reply-To: <420061@nixpkgs.nixlore.dev>
References: <420061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420061/commits/50d875badcd7d4860aaa3bbd3dfec382331afad6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 7c4cbeea8ee659bb40035052b26f94cbc71c2a44)
---
 pkgs/by-name/rp/rpcs3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 2c00a3dc91d6..e4fd20dcb7f3 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation {
       flatbuffers
       llvm_18
       libSM
-      opencv
+      opencv.cxxdev
     ]
     ++ cubeb.passthru.backendLibs
     ++ lib.optional faudioSupport faudio
