From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-lang: correct licenses for libmathdx
Date: Tue, 24 Jun 2025 23:53:38 +0000
Message-ID: <419722.patch.63ff97187b5c@nixpkgs.nixlore.dev>
In-Reply-To: <419722@nixpkgs.nixlore.dev>
References: <419722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419722/commits/63ff97187b5c81d46f219163c3ebe1455c5d9e4b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/python-modules/warp-lang/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 6cc8c8aaaa0c..b544581e9055 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -97,7 +97,12 @@ let
         # Some of the libmathdx routines were written by or derived
         # from code written by Meta Platforms, Inc. and affiliates and
         # are subject to the BSD License.
-        bsd
+        bsd3
+
+        # Some of the libmathdx routines were written by or derived from
+        # code written by Victor Zverovich and are subject to the following
+        # license:
+        mit
       ];
       platforms = with lib.platforms; linux ++ [ "x86_64-windows" ];
       maintainers = with lib.maintainers; [ yzx9 ];
