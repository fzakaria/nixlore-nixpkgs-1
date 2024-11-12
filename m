From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: 2.20240825.2 -> 2.20241110.0
Date: Tue, 12 Nov 2024 13:08:39 +0000
Message-ID: <355420.patch.a110a7e9a1a5@nixpkgs.nixlore.dev>
In-Reply-To: <355420@nixpkgs.nixlore.dev>
References: <355420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355420/commits/a110a7e9a1a53e8955ead0cdf3fdee306120e007
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 772cc1be0b4b2ae512f92c470725520ef78db22c)
---
 pkgs/servers/invidious/shards.nix    | 25 +++++++++++++++----------
 pkgs/servers/invidious/versions.json |  8 ++++----
 2 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/invidious/shards.nix b/pkgs/servers/invidious/shards.nix
index 97979576efa6..bdd058481148 100644
--- a/pkgs/servers/invidious/shards.nix
+++ b/pkgs/servers/invidious/shards.nix
@@ -11,19 +11,24 @@
   };
   backtracer = {
     url = "https://github.com/sija/backtracer.cr.git";
-    rev = "v1.2.1";
-    sha256 = "02r1l7rn2wsljkx495s5s7j04zgn73m2kx0hkzs7620camvlwbqq";
+    rev = "v1.2.2";
+    sha256 = "1rknyylsi14m7i77x7c3138wdw27i4f6sd78m3srw851p47bwr20";
   };
   db = {
     url = "https://github.com/crystal-lang/crystal-db.git";
-    rev = "v0.10.1";
-    sha256 = "03c5h14z6h2mxnx949lihnyqjd19hcj38iasdwq9fp95h8cld376";
+    rev = "v0.13.1";
+    sha256 = "02b79bdv5h460ay0vkpwi5q69b1qrm9z29z02p09xb03hijxskpd";
   };
   exception_page = {
     url = "https://github.com/crystal-loot/exception_page.git";
     rev = "v0.2.2";
     sha256 = "1c8askb9b7621jjz5pjj6b8pdbhw3r1l3dym6swg1saspf5j3jwi";
   };
+  http_proxy = {
+    url = "https://github.com/mamantoha/http_proxy.git";
+    rev = "v0.10.3";
+    sha256 = "1hgghjy611m9bbmq8drvzs30mymkq2s4d18lp19543qls58h80vs";
+  };
   kemal = {
     url = "https://github.com/kemalcr/kemal.git";
     rev = "v1.1.2";
@@ -36,8 +41,8 @@
   };
   pg = {
     url = "https://github.com/will/crystal-pg.git";
-    rev = "v0.24.0";
-    sha256 = "07i5bqkv5j6y6f8v5cpqdxc5wzzrvgv3ds24znv4mzv6nc84csn4";
+    rev = "v0.28.0";
+    sha256 = "0g1kdpnz7sr7hpama0y3s70v5xjhi7jm2ypb1w503cfvr30qffpm";
   };
   protodec = {
     url = "https://github.com/iv-org/protodec.git";
@@ -51,12 +56,12 @@
   };
   spectator = {
     url = "https://github.com/icy-arctic-fox/spectator.git";
-    rev = "v0.10.4";
-    sha256 = "0rcxq2nbslvwrd8m9ajw6dzaw3hagxmkdy9s8p34cgnr4c9dijdq";
+    rev = "v0.10.6";
+    sha256 = "0w6mv1q44is2m19pyspkyiwm84h55nchsm4pp82gdbb0j9ylhckx";
   };
   sqlite3 = {
     url = "https://github.com/crystal-lang/crystal-sqlite3.git";
-    rev = "v0.18.0";
-    sha256 = "03nnvpchhq9f9ywsm3pk2rrj4a3figw7xs96zdziwgr5znkz6x93";
+    rev = "v0.21.0";
+    sha256 = "1mhg59l6qgmf14zjrais0jfn1h5jj9j32fy7fb0gkp9zhpa7x6vs";
   };
 }
diff --git a/pkgs/servers/invidious/versions.json b/pkgs/servers/invidious/versions.json
index 4a4776b17649..42094487b886 100644
--- a/pkgs/servers/invidious/versions.json
+++ b/pkgs/servers/invidious/versions.json
@@ -1,9 +1,9 @@
 {
   "invidious": {
-    "hash": "sha256-oNkEFATRVgPC8Bhp0v04an3LvqgsSEjLZdeblb7n8TI=",
-    "version": "2.20240825.2",
-    "date": "2024.08.26",
-    "commit": "4782a670"
+    "hash": "sha256-O5Uv5Qat7Is/0gk0HVi8Hr2UPMLXQw7AwYnjOFaaTP8=",
+    "version": "2.20241110.0",
+    "date": "2024.11.10",
+    "commit": "5d2dd40b"
   },
   "videojs": {
     "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="
