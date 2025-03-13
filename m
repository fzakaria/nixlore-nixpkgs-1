From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.keras: switch to primary alias in release-cuda
Date: Thu, 13 Mar 2025 03:19:38 +0000
Message-ID: <389421.patch.082d059e75bd@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/082d059e75bd578890cb97fd7791e0f02becda21
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `Keras` and `keras` refer to the same package, but only the second
one is the canonical name.
---
 pkgs/top-level/release-cuda.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 6f49fde4bbb9..9b6f97a0dbe5 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -126,7 +126,7 @@ let
         grad-cam = linux;
         jaxlib = linux;
         jax = linux;
-        Keras = linux;
+        keras = linux;
         kornia = linux;
         mmcv = linux;
         mxnet = linux;
