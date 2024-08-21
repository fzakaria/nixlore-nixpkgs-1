From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compressDrv: fix a confusing comment
Date: Wed, 21 Aug 2024 18:53:06 +0000
Message-ID: <336383.patch.26249b62fdaf@nixpkgs.nixlore.dev>
In-Reply-To: <336383@nixpkgs.nixlore.dev>
References: <336383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336383/commits/26249b62fdaf49888148bff5d3e899821237c7a7
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/compress-drv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
index f1ace8c7a7aa..beb7412ee648 100644
--- a/pkgs/build-support/compress-drv/default.nix
+++ b/pkgs/build-support/compress-drv/default.nix
@@ -41,7 +41,7 @@
   compressDrv pkgs.spdx-license-list-data.json {
     formats = ["json"];
     compressors = {
-      "json" = "${zopfli}/bin/zopfli --keep {}";
+      gz = "${zopfli}/bin/zopfli --keep {}";
     };
   }
   =>
