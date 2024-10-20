From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] cl-avro: bump to tip of trunk
Date: Sun, 20 Oct 2024 01:20:17 +0000
Message-ID: <349892.patch.190f9d45d304@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892/commits/190f9d45d3047048b740650e29c8ea2fc38f1ba6
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index bced196f266c..76073f1da355 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -303,22 +303,12 @@ let
     src = pkgs.fetchFromGitHub {
       owner = "SahilKang";
       repo = "cl-avro";
-      rev = "7d624253e98afb987a01729bd72c99bae02f0d7d";
-      hash = "sha256-AlTn+Q1gKnAFEfcnz9+VeHz681pPIirg2za3VXYiNWk=";
+      rev = "b8fa26320fa0ae88390215140d57f9cca937f691";
+      hash = "sha256-acXsotvKWuffrLbrG9YJ8yZc5E6WC8N0qCFCAiX6N0Q=";
     };
     lispLibs = with self; [
-      alexandria
-      babel
-      chipz
-      closer-mop
-      ieee-floats
-      flexi-streams
-      local-time
-      local-time-duration
-      md5
-      salza2
-      st-json
-      time-interval
+      alexandria babel chipz closer-mop ieee-floats flexi-streams local-time
+      local-time-duration md5 salza2 st-json time-interval
       trivial-extensible-sequences
     ];
   };
