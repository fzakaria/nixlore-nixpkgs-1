From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rpcs3: use OpenCV's cxxdev output
Date: Tue, 24 Jun 2025 23:34:29 +0000
Message-ID: <419716.patch.7c4cbeea8ee6@nixpkgs.nixlore.dev>
In-Reply-To: <419716@nixpkgs.nixlore.dev>
References: <419716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419716/commits/7c4cbeea8ee659bb40035052b26f94cbc71c2a44
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/rp/rpcs3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 097f83d4c951..91cd8081ea54 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
       flatbuffers
       llvm_18
       libSM
-      opencv
+      opencv.cxxdev
       cubeb
     ]
     ++ lib.optional faudioSupport faudio
