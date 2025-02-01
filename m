From: =?utf-8?q?Martin_Ha=CC=88cker?= <mhaecker@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] mumble: fix build against poco 1.14.1
Date: Sat, 01 Feb 2025 08:22:08 +0000
Message-ID: <378470.patch.7aec727f4598@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/7aec727f4598753670146583ee3d389566b3b707
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 43f91c227027..3205630ce61c 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -13,6 +13,7 @@
   protobuf,
   speex,
   libcap,
+  utf8proc,
   alsa-lib,
   python3,
   rnnoise,
@@ -99,6 +100,7 @@ let
           qt5.qtsvg
           rnnoise
           speex
+          utf8proc
         ]
         ++ lib.optional (!jackSupport) alsa-lib
         ++ lib.optional jackSupport libjack2
