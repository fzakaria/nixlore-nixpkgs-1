From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qv2ray: fix build
Date: Wed, 16 Oct 2024 09:25:31 +0000
Message-ID: <348992.patch.a0de6c1eab2e@nixpkgs.nixlore.dev>
In-Reply-To: <348992@nixpkgs.nixlore.dev>
References: <348992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348992/commits/a0de6c1eab2e0693d4edd039486b8a24b083e968
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/qv2ray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
index 1105933a9afa..bf3dd2bd23e3 100644
--- a/pkgs/applications/networking/qv2ray/default.nix
+++ b/pkgs/applications/networking/qv2ray/default.nix
@@ -6,7 +6,7 @@
 , qttools
 , cmake
 , grpc
-, protobuf
+, protobuf_21
 , openssl
 , pkg-config
 , c-ares
@@ -57,7 +57,7 @@ mkDerivation rec {
     libGL
     zlib
     grpc
-    protobuf
+    protobuf_21
     openssl
     c-ares
   ];
