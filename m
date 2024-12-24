From: "Takeshi Abe" <tabe@fixedpoint.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.curl: 5.2.1 -> 6.0.1
Date: Tue, 24 Dec 2024 07:28:39 +0000
Message-ID: <367838.patch.3cfe38339c76@nixpkgs.nixlore.dev>
In-Reply-To: <367838@nixpkgs.nixlore.dev>
References: <367838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367838/commits/3cfe38339c76c0a20b9b131fb79612e711d7474d
X-GitHub-Login: tabe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on darwin.
---
 pkgs/development/r-modules/cran-packages.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 5ab76e95d392..a296422f8d29 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -52461,8 +52461,8 @@
     },
     "curl": {
       "name": "curl",
-      "version": "5.2.1",
-      "sha256": "147smp4am6z23c3j21bd0zcjxsmhnkkssn4wrlpwl6xa1264syja",
+      "version": "6.0.1",
+      "sha256": "sha256-hByQvtd0X5cqtSTlQrH1w2MnZ+PVIcFj1IPkNvPUI2I=",
       "depends": []
     },
     "currencyapi": {
