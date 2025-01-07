From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nginx/modules: remove with lib in meta
Date: Tue, 07 Jan 2025 17:59:22 +0000
Message-ID: <371870.patch.c8cd1bb3ce4a@nixpkgs.nixlore.dev>
In-Reply-To: <371870@nixpkgs.nixlore.dev>
References: <371870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371870/commits/c8cd1bb3ce4a3e3ee7d28111fa7157f904f35524
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/servers/http/nginx/modules.nix | 208 ++++++++++++++--------------
 1 file changed, 104 insertions(+), 104 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 44575bb91b57..556672965c27 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -51,10 +51,10 @@ let
       "${src}/patch/${patchName}.patch"
     ];
 
-    meta = with lib; {
+    meta = {
       description = "Forward proxy module for CONNECT request handling";
       homepage = "https://github.com/chobits/ngx_http_proxy_connect_module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -74,10 +74,10 @@ let self = {
 
     inputs = [ openssl ];
 
-    meta = with lib; {
+    meta = {
       description = "Validates Akamai v2 query string tokens";
       homepage = "https://github.com/kaltura/nginx-akamai-token-validate-module";
-      license = with licenses; [ agpl3Only ];
+      license = with lib.licenses; [ agpl3Only ];
       maintainers = [ ];
     };
   };
@@ -106,10 +106,10 @@ let self = {
         }))
     ];
 
-    meta = with lib; {
+    meta = {
       description = "Integrate ARPA2 Resource ACLs into nginx";
       homepage = "https://gitlab.com/arpa2/nginx-auth-a2aclr";
-      license = with licenses; [ isc ];
+      license = with lib.licenses; [ isc ];
       maintainers = [ ];
     };
   };
@@ -124,10 +124,10 @@ let self = {
       sha256 = "10z67g40w7wpd13fwxyknkbg3p6hn61i4v8xw6lh27br29v1y6h9";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Proxy to authenticated AWS services";
       homepage = "https://github.com/anomalizer/ngx_aws_auth";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -149,10 +149,10 @@ let self = {
 
     inputs = [ brotli ];
 
-    meta = with lib; {
+    meta = {
       description = "Brotli compression";
       homepage = "https://github.com/google/ngx_brotli";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -167,10 +167,10 @@ let self = {
       sha256 = "0va4jz36mxj76nmq05n3fgnpdad30cslg7c10vnlhdmmic9vqncd";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Adds ability to purge content from FastCGI, proxy, SCGI and uWSGI caches";
       homepage = "https://github.com/nginx-modules/ngx_cache_purge";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -185,10 +185,10 @@ let self = {
       sha256 = "1idj0cqmfsdqawjcqpr1fsq670fdki51ksqk2lslfpcs3yrfjpqh";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Collection of small and useful nginx add-ons";
       homepage = "https://github.com/FRiCKLE/ngx_coolkit";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -205,10 +205,10 @@ let self = {
 
     inputs = [ expat ];
 
-    meta = with lib; {
+    meta = {
       description = "WebDAV PROPFIND,OPTIONS,LOCK,UNLOCK support";
       homepage = "https://github.com/arut/nginx-dav-ext-module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -223,10 +223,10 @@ let self = {
       hash= "sha256-/RQUVHwIdNqm3UemQ/oNs2ksg8beziA4Pxejd5Yg0Pg=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Adds additional generic tools that module developers can use in their own modules";
       homepage = "https://github.com/vision5/ngx_devel_kit";
-      license = with licenses; [ bsd3 ];
+      license = with lib.licenses; [ bsd3 ];
       maintainers = [ ];
     };
   };
@@ -243,10 +243,10 @@ let self = {
       hash = "sha256-K7oOE0yxPYLf+3YMVbBsncpHRpGHXjs/8B5QPO3MQC4=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Brings echo, sleep, time, exec and more shell-style goodies to Nginx";
       homepage = "https://github.com/openresty/echo-nginx-module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -261,11 +261,11 @@ let self = {
       sha256 = "0nar45lp3jays3p6b01a78a6gwh6v0snpzcncgiphcqmj5kw8ipg";
     };
 
-    meta = with lib; {
+    meta = {
       description = " Fancy indexes module";
       homepage = "https://github.com/aperezdc/ngx-fancyindex";
-      license = with licenses; [ bsd2 ];
-      maintainers = with maintainers; [ aneeshusa ];
+      license = with lib.licenses; [ bsd2 ];
+      maintainers = with lib.maintainers; [ aneeshusa ];
     };
   };
 
@@ -279,10 +279,10 @@ let self = {
       sha256 = "1ycb5zd9sw60ra53jpak1m73zwrjikwhrrh9q6266h1mlyns7zxm";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Fluentd data collector";
       homepage = "https://github.com/fluent/nginx-fluentd-module";
-      license = with licenses; [ asl20 ];
+      license = with lib.licenses; [ asl20 ];
       maintainers = [ ];
     };
   };
@@ -299,11 +299,11 @@ let self = {
 
     inputs = [ libmaxminddb ];
 
-    meta = with lib; {
+    meta = {
       description = "Creates variables with values from the maxmind geoip2 databases";
       homepage = "https://github.com/leev/ngx_http_geoip2_module";
-      license = with licenses; [ bsd2 ];
-      maintainers = with maintainers; [ pinpox ];
+      license = with lib.licenses; [ bsd2 ];
+      maintainers = with lib.maintainers; [ pinpox ];
     };
   };
 
@@ -327,10 +327,10 @@ let self = {
 
     inputs = [ libbsd ];
 
-    meta = with lib; {
+    meta = {
       description = " IP address anonymizer";
       homepage = "https://github.com/masonicboom/ipscrub";
-      license = with licenses; [ bsd3 ];
+      license = with lib.licenses; [ bsd3 ];
       maintainers = [ ];
     };
   };
@@ -345,10 +345,10 @@ let self = {
       sha256 = "0kkrd08zpcwx938i2is07vq6pgjkvn97xzjab0g4zaz8bivgmjp8";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Limit the total speed from the specific user";
       homepage = "https://github.com/yaoweibin/nginx_limit_speed_module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -363,10 +363,10 @@ let self = {
       sha256 = "1kpnhl4b50zim84z22ahqxyxfq4jv8ab85kzsy2n5ciqbyg491lz";
     };
 
-    meta = with lib; {
+    meta = {
       description = "HTTP live module";
       homepage = "https://github.com/arut/nginx-live-module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -399,10 +399,10 @@ let self = {
 
     allowMemoryWriteExecute = true;
 
-    meta = with lib; {
+    meta = {
       description = "Embed the Power of Lua";
       homepage = "https://github.com/openresty/lua-nginx-module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -420,10 +420,10 @@ let self = {
     inputs = [ luajit_openresty ];
     allowMemoryWriteExecute = true;
 
-    meta = with lib; {
+    meta = {
       description = "Expose Lua API to ngx_lua for Nginx upstreams";
       homepage = "https://github.com/openresty/lua-upstream-nginx-module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -440,10 +440,10 @@ let self = {
 
     inputs = [ curl geoip libmodsecurity libxml2 lmdb yajl ];
 
-    meta = with lib; {
+    meta = {
       description = "Open source, cross platform web application firewall (WAF)";
       homepage = "https://github.com/SpiderLabs/ModSecurity";
-      license = with licenses; [ asl20 ];
+      license = with lib.licenses; [ asl20 ];
       maintainers = [ ];
     };
   };
@@ -458,11 +458,11 @@ let self = {
       sha256 = "sha256-X+ygIesQ9PGm5yM+u1BOLYVpm1172P8jWwXNr3ixFY4=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Set, add, and clear arbitrary output headers";
       homepage = "https://github.com/openresty/headers-more-nginx-module";
-      license = with licenses; [ bsd2 ];
-      maintainers = with maintainers; [ SuperSandro2000 ];
+      license = with lib.licenses; [ bsd2 ];
+      maintainers = with lib.maintainers; [ SuperSandro2000 ];
     };
   };
 
@@ -476,10 +476,10 @@ let self = {
       sha256 = "12dxcyy6wna1fccl3a9lnsbymd6p4apnwz6c24w74v97qvpfdxqd";
     };
 
-    meta = with lib; {
+    meta = {
       description = "MPEG-TS Live Module";
       homepage = "https://github.com/arut/nginx-ts-module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -494,10 +494,10 @@ let self = {
       sha256 = "0b5pnqkgg18kbw5rf2ifiq7lsx5rqmpqsql6hx5ycxjzxj6acfb3";
     } + "/naxsi_src";
 
-    meta = with lib; {
+    meta = {
       description = "Open-source, high performance, low rules maintenance WAF";
       homepage = "https://github.com/nbs-system/naxsi";
-      license = with licenses; [ gpl3 ];
+      license = with lib.licenses; [ gpl3 ];
       maintainers = [ ];
     };
   };
@@ -524,10 +524,10 @@ let self = {
 
     inputs = [ which ];
 
-    meta = with lib; {
+    meta = {
       description = "Subset of the JavaScript language that allows extending nginx functionality";
       homepage = "https://nginx.org/en/docs/njs/";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -546,10 +546,10 @@ let self = {
 
     inputs = [ opentracing-cpp ];
 
-    meta = with lib; {
+    meta = {
       description = "Enable requests served by nginx for distributed tracing via The OpenTracing Project";
       homepage = "https://github.com/opentracing-contrib/nginx-opentracing";
-      license = with licenses; [ asl20 ];
+      license = with lib.licenses; [ asl20 ];
       maintainers = [ ];
     };
   };
@@ -579,10 +579,10 @@ let self = {
     inputs = [ zlib libuuid ]; # psol deps
     allowMemoryWriteExecute = true;
 
-    meta = with lib; {
+    meta = {
       description = "Automatic PageSpeed optimization";
       homepage = "https://github.com/apache/incubator-pagespeed-ngx";
-      license = with licenses; [ asl20 ];
+      license = with lib.licenses; [ asl20 ];
       maintainers = [ ];
     };
   };
@@ -599,10 +599,10 @@ let self = {
 
     inputs = [ pam ];
 
-    meta = with lib; {
+    meta = {
       description = "Use PAM for simple http authentication";
       homepage = "https://github.com/sto/ngx_http_auth_pam_module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -617,10 +617,10 @@ let self = {
       sha256 = "00fii8bjvyipq6q47xhjhm3ylj4rhzmlk3qwxmfpdn37j7bc8p8c";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Pinba module for nginx";
       homepage = "https://github.com/tony2001/ngx_http_pinba_module";
-      license = with licenses; [ unfree ]; # no license in repo
+      license = with lib.licenses; [ unfree ]; # no license in repo
       maintainers = [ ];
     };
   };
@@ -635,10 +635,10 @@ let self = {
       sha256 = "0ijka32b37dl07k2jl48db5a32ix43jaczrpjih84cvq8yph0jjr";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Pure stream http push technology";
       homepage = "https://github.com/wandenberg/nginx-push-stream-module";
-      license = with licenses; [ gpl3 ];
+      license = with lib.licenses; [ gpl3 ];
       maintainers = [ ];
     };
   };
@@ -653,10 +653,10 @@ let self = {
       sha256 = "0y45bswk213yhkc2v1xca2rnsxrhx8v6azxz9pvi71vvxcggqv6h";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Media Streaming Server";
       homepage = "https://github.com/arut/nginx-rtmp-module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -674,10 +674,10 @@ let self = {
 
     inputs = [ openssl ];
 
-    meta = with lib; {
+    meta = {
       description = "Generates CDN tokens, either as a cookie or as a query string parameter";
       homepage = "https://github.com/kaltura/nginx-secure-token-module";
-      license = with licenses; [ agpl3Only ];
+      license = with lib.licenses; [ agpl3Only ];
       maintainers = [ ];
     };
   };
@@ -692,10 +692,10 @@ let self = {
       hash = "sha256-jMMj3Ki1uSfQzagoB/O4NarxPjiaF9YRwjSKo+cgMxo=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Various set_xxx directives added to the rewrite module (md5/sha1, sql/json quoting and many more)";
       homepage = "https://github.com/openresty/set-misc-nginx-module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -710,10 +710,10 @@ let self = {
       sha256 = "136zjipaz7iikgcgqwdv1mrh3ya996zyzbkdy6d4k07s2h9g7hy6";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Shibboleth auth request";
       homepage = "https://github.com/nginx-shib/nginx-http-shibboleth";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -728,10 +728,10 @@ let self = {
       sha256 = "1x5hm6r0dkm02ffny8kjd7mmq8przyd9amg2qvy5700x6lb63pbs";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Implements a collection of augmented statistics based on HTTP-codes and upstreams response time";
       homepage = "https://github.com/goldenclone/nginx-sla";
-      license = with licenses; [ unfree ]; # no license in repo
+      license = with lib.licenses; [ unfree ]; # no license in repo
       maintainers = [ ];
     };
   };
@@ -746,10 +746,10 @@ let self = {
       sha256 = "1gyza02pcws3zqm1phv3ag50db5gnapxyjwy8skjmvawz7p5bmxr";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Adds ability to cache static files";
       homepage = "https://github.com/friCKLE/ngx_slowfs_cache";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -764,10 +764,10 @@ let self = {
       sha256 = "0p6b0hcws39n27fx4xp9k4hb3pcv7b6kah4qqaj0pzjy3nbp4gj7";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Expose querystring parameters sorted in a variable";
       homepage = "https://github.com/wandenberg/nginx-sorted-querystring-module";
-      license = with licenses; [ mit ];
+      license = with lib.licenses; [ mit ];
       maintainers = [ ];
     };
   };
@@ -784,11 +784,11 @@ let self = {
 
     inputs = [ libkrb5 ];
 
-    meta = with lib; {
+    meta = {
       description = "SPNEGO HTTP Authentication Module";
       homepage = "https://github.com/stnoonan/spnego-http-auth-nginx-module";
-      license = with licenses; [ bsd2 ];
-      maintainers = teams.deshaw.members;
+      license = with lib.licenses; [ bsd2 ];
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -802,10 +802,10 @@ let self = {
       sha256 = "1x8j4i1i2ahrr7qvz03vkldgdjdxi6mx75mzkfizfcc8smr4salr";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Send statistics to statsd";
       homepage = "https://github.com/harvesthq/nginx-statsd";
-      license = with licenses; [ bsd3 ];
+      license = with lib.licenses; [ bsd3 ];
       maintainers = [ ];
     };
   };
@@ -820,10 +820,10 @@ let self = {
       sha256 = "1jdj1kik6l3rl9nyx61xkqk7hmqbncy0rrqjz3dmjqsz92y8zaya";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Stream server traffic status core module";
       homepage = "https://github.com/vozlt/nginx-module-stream-sts";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -838,10 +838,10 @@ let self = {
       sha256 = "0nvb29641x1i7mdbydcny4qwlvdpws38xscxirajd2x7nnfdflrk";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Stream server traffic status module";
       homepage = "https://github.com/vozlt/nginx-module-sts";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -856,10 +856,10 @@ let self = {
       sha256 = "sha256-3sWgue6QZYwK69XSi9q8r3WYGVyMCIgfqqLvPBHqJKU=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Filter module which can do both regular expression and fixed string substitutions";
       homepage = "https://github.com/yaoweibin/ngx_http_substitutions_filter_module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -874,10 +874,10 @@ let self = {
       sha256 = "19c6w6wscbq9phnx7vzbdf4ay6p2ys0g7kp2rmc9d4fb53phrhfx";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Nginx sysguard module";
       homepage = "https://github.com/vozlt/nginx-module-sysguard";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -892,10 +892,10 @@ let self = {
       sha256 = "8veZP516oC7TESO368ZsZreetbDt+1eTcamk7P1kWjU=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Handle file uploads using multipart/form-data encoding and resumable uploads";
       homepage = "https://github.com/fdintino/nginx-upload-module";
-      license = with licenses; [ bsd3 ];
+      license = with lib.licenses; [ bsd3 ];
       maintainers = [ ];
     };
   };
@@ -910,10 +910,10 @@ let self = {
       sha256 = "06y7k04072xzqyqyb08m0vaaizkp4rfwm0q7i735imbzw2rxb74l";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Support upstream health check";
       homepage = "https://github.com/yaoweibin/nginx_upstream_check_module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -930,10 +930,10 @@ let self = {
 
     inputs = [ msgpuck.dev yajl ];
 
-    meta = with lib; {
+    meta = {
       description = "Tarantool NginX upstream module (REST, JSON API, websockets, load balancing)";
       homepage = "https://github.com/tarantool/nginx_upstream_module";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -948,10 +948,10 @@ let self = {
       sha256 = "0mk1gjmfnry6hgdsnlavww9bn7223idw50jlkhh5k00q5509w4ip";
     };
 
-    meta = with lib; {
+    meta = {
       description = "URL encoding converting module";
       homepage = "https://github.com/vozlt/nginx-module-url";
-      license = with licenses; [ bsd2 ];
+      license = with lib.licenses; [ bsd2 ];
       maintainers = [ ];
     };
   };
@@ -969,10 +969,10 @@ let self = {
 
     inputs = [ ffmpeg-headless libjpeg ];
 
-    meta = with lib; {
+    meta = {
       description = "Extract thumbs from a video file";
       homepage = "https://github.com/wandenberg/nginx-video-thumbextractor-module";
-      license = with licenses; [ gpl3 ];
+      license = with lib.licenses; [ gpl3 ];
       maintainers = [ ];
     };
   };
@@ -993,10 +993,10 @@ let self = {
 
     inputs = [ ffmpeg_6-headless fdk_aac openssl libxml2 libiconv ];
 
-    meta = with lib; {
+    meta = {
       description = "VOD packager";
       homepage = "https://github.com/kaltura/nginx-vod-module";
-      license = with licenses; [ agpl3Only ];
+      license = with lib.licenses; [ agpl3Only ];
       maintainers = [ ];
     };
   };
@@ -1011,11 +1011,11 @@ let self = {
       sha256 = "sha256-ReTmYGVSOwtnYDMkQDMWwxw09vT4iHYfYZvgd8iBotk=";
     };
 
-    meta = with lib; {
+    meta = {
       description = "Virtual host traffic status module";
       homepage = "https://github.com/vozlt/nginx-module-vts";
-      license = with licenses; [ bsd2 ];
-      maintainers = with maintainers; [ SuperSandro2000 ];
+      license = with lib.licenses; [ bsd2 ];
+      maintainers = with lib.maintainers; [ SuperSandro2000 ];
     };
   };
 
@@ -1031,11 +1031,11 @@ let self = {
 
     inputs = [ zstd ];
 
-    meta = with lib; {
+    meta = {
       description = "Nginx modules for the Zstandard compression";
       homepage = "https://github.com/tokers/zstd-nginx-module";
-      license = with licenses; [ bsd2 ];
-      maintainers = with maintainers; [ SuperSandro2000 ];
+      license = with lib.licenses; [ bsd2 ];
+      maintainers = with lib.maintainers; [ SuperSandro2000 ];
     };
   };
 }; in self // lib.optionalAttrs config.allowAliases {
