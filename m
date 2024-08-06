From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] compress-drv: add htm, otf formats to default
Date: Tue, 06 Aug 2024 16:04:52 +0000
Message-ID: <332752.patch.6449d32b0a0f@nixpkgs.nixlore.dev>
In-Reply-To: <332752@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752/commits/6449d32b0a0f94bd6e6bc057acecb16ce00a0ffc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/compress-drv/web.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
index d60a67b0b75d..55942e327cee 100644
--- a/pkgs/build-support/compress-drv/web.nix
+++ b/pkgs/build-support/compress-drv/web.nix
@@ -109,10 +109,12 @@ drv:
   formats ? [
     "css"
     "eot"
+    "htm"
     "html"
     "js"
     "json"
     "map"
+    "otf"
     "svg"
     "ttf"
     "txt"
