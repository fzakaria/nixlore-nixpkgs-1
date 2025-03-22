From: "Seggy Umboh" <seggy.umboh@coupa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elasticsearchPlugins.analysis-smartcn: inline reference to lib since there is only one in meta
Date: Sat, 22 Mar 2025 11:19:24 +0000
Message-ID: <392067.patch.42bfec7a735d@nixpkgs.nixlore.dev>
In-Reply-To: <392067@nixpkgs.nixlore.dev>
References: <392067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392067/commits/42bfec7a735d563b000669ff637c1acb8b040de5
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f503b2e4fe1bbe056de874cd8c6d753a1b20ee8d)
---
 pkgs/servers/search/elasticsearch/plugins.nix | 40 +++++++++----------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index 1623bc647f55..aedb10f9e210 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -41,10 +41,10 @@ in
         if version == "7.17.16" then "sha256-wgm6N5fofs5wTM25ZT3dJkg7iDesXsc3Up419IAY9gk="
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/analysis-icu";
       description = "ICU Analysis plugin integrates the Lucene ICU module into elasticsearch";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 
@@ -57,10 +57,10 @@ in
         if version == "7.17.16" then "sha256-SShdBcWfm21XoVhghSSiWIhsoXzG7wz6162iOmuf5EU="
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/analysis-kuromoji";
       description = "Japanese (kuromoji) Analysis plugin integrates Lucene kuromoji analysis module into Elasticsearch";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 
@@ -73,10 +73,10 @@ in
         if version == "7.17.9" then "sha256-iY25apDkS6s0RoR9dVL2o/hFuUo6XhMzLjl8wDSFejk="
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/vhyza/elasticsearch-analysis-lemmagen";
       description = "LemmaGen Analysis plugin provides jLemmaGen lemmatizer as Elasticsearch token filter";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
       broken = true; # Not released yet for ES 7.17.10
     };
   };
@@ -90,10 +90,10 @@ in
         if version == "7.17.16" then "sha256-S/Cp9opeLitFh2/3Qw7/MFt6GcYKufxXKD6cJSi3SaQ="
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/analysis-phonetic";
       description = "Phonetic Analysis plugin integrates phonetic token filter analysis with elasticsearch";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 
@@ -108,10 +108,10 @@ in
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/analysis-smartcn";
       description = "Smart Chinese Analysis plugin integrates Lucene Smart Chinese analysis module into Elasticsearch";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 
@@ -124,10 +124,10 @@ in
         if version == "7.17.16" then "sha256-hMErTLd5fXg420Olz+j6Zv7WByA1aNq9FlEgCtkYIxY="
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/discovery-ec2";
       description = "EC2 discovery plugin uses the AWS API for unicast discovery";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 
@@ -140,10 +140,10 @@ in
         if version == "7.17.16" then "sha256-z0gfdx98urCzdQNlVn99CmteG6jweOmUDmGJW89twtU="
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/ingest-attachment";
       description = "Ingest processor that uses Apache Tika to extract contents";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 
@@ -156,10 +156,10 @@ in
         if version == "7.17.16" then "sha256-TWMN8jzFjzBVTUB+zn4tJr47VMXHC8U+014BvnArK8M="
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/repository-s3";
       description = "S3 repository plugin adds support for using AWS S3 as a repository for Snapshot/Restore";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 
@@ -172,10 +172,10 @@ in
         if version == "7.17.16" then "sha256-hG5wy1Xw4T1NzI7pja3CejwJg002/n6YqM1/QaVSWbg="
         else throw "unsupported version ${version} for plugin ${pluginName}";
     };
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/repository-gcs";
       description = "GCS repository plugin adds support for using Google Cloud Storage as a repository for Snapshot/Restore";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 
@@ -194,10 +194,10 @@ in
           hash = "sha256-j8dz7rUKWqMvT6EksoFIuGJzYcgdMipKeg2d8UtzlDI=";
         }
       else throw "unsupported version ${version} for plugin ${pluginName}";
-    meta = with lib; {
+    meta = {
       homepage = "https://search-guard.com";
       description = "Elasticsearch plugin that offers encryption, authentication, and authorisation";
-      license = licenses.asl20;
+      license = lib.licenses.asl20;
     };
   };
 }
