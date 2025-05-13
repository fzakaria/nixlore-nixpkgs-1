From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam26Packages.elvis-erlang: 4.0.0 -> 4.1.1
Date: Tue, 13 May 2025 05:58:37 +0000
Message-ID: <406677.patch.0ead409018e4@nixpkgs.nixlore.dev>
In-Reply-To: <406677@nixpkgs.nixlore.dev>
References: <406677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406677/commits/0ead409018e4a3426677d1931158f51074fcacf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/elvis-erlang/default.nix     |  4 +--
 .../beam-modules/elvis-erlang/rebar-deps.nix  | 30 +++++++++----------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/beam-modules/elvis-erlang/default.nix b/pkgs/development/beam-modules/elvis-erlang/default.nix
index b6aba202b7d8..9599f9f335a3 100644
--- a/pkgs/development/beam-modules/elvis-erlang/default.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/default.nix
@@ -11,12 +11,12 @@
 rebar3Relx rec {
   releaseType = "escript";
   pname = "elvis-erlang";
-  version = "4.0.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "inaka";
     repo = "elvis";
-    hash = "sha256-HJH/p8EHE4zor0LOczpOlDy6sPSI+WVWIS22hGhjQ0s=";
+    hash = "sha256-9aOJpKYb+M07bi6aEMt5Gtr/edOGm+jyA8bxiLyUd0g=";
     tag = version;
   };
 
diff --git a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
index 0f53e0ea4ed7..ff3450f97c77 100644
--- a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
@@ -14,11 +14,11 @@ let
   packages = with self; {
     unicode_util_compat = builder {
       name = "unicode_util_compat";
-      version = "0.7.0";
+      version = "0.7.1";
       src = fetchHex {
         pkg = "unicode_util_compat";
-        version = "0.7.0";
-        sha256 = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
+        version = "0.7.1";
+        sha256 = "sha256-s6kXhUzjriM2GXRK0eAQLgVnMTZ3b7L6diNPPgOyNkI=";
       };
       beamDeps = [ ];
     };
@@ -44,11 +44,11 @@ let
     };
     mimerl = builder {
       name = "mimerl";
-      version = "1.3.0";
+      version = "1.4.0";
       src = fetchHex {
         pkg = "mimerl";
-        version = "1.3.0";
-        sha256 = "sha256-oeFaUNGIchfelfC5sHk+MoU/fCWKXNInZQiJs4g5/p0=";
+        version = "1.4.0";
+        sha256 = "sha256-E68V+faMZYhOzKOjiR1Qp7V9ghUnkvPhnYhlCqEmsUQ=";
       };
       beamDeps = [ ];
     };
@@ -74,11 +74,11 @@ let
     };
     certifi = builder {
       name = "certifi";
-      version = "2.13.0";
+      version = "2.15.0";
       src = fetchHex {
         pkg = "certifi";
-        version = "2.13.0";
-        sha256 = "sha256-jz2VM6DwYHCv39XVlrMuIcZYBmekkokYUbDic3vFB6E=";
+        version = "2.15.0";
+        sha256 = "sha256-sUftIs5x1y6v2tlPBVFlwcGC9hov9J3yi8xx0dW5SmA=";
       };
       beamDeps = [ ];
     };
@@ -104,11 +104,11 @@ let
     };
     katana_code = builder {
       name = "katana_code";
-      version = "2.1.1";
+      version = "2.4.1";
       src = fetchHex {
         pkg = "katana_code";
-        version = "2.1.1";
-        sha256 = "sha256-BoDzNSW5qILm9NMCJRixXEb2SL17Db6GkAmA/hwpFAQ=";
+        version = "2.4.1";
+        sha256 = "sha256-WO/GO12dq8giMMq1DN5/eyWSh6aQ7Wmfeaf6gPSbCzo=";
       };
       beamDeps = [ ];
     };
@@ -162,11 +162,11 @@ let
     };
     elvis_core = builder {
       name = "elvis_core";
-      version = "4.0.0";
+      version = "4.1.1";
       src = fetchHex {
         pkg = "elvis_core";
-        version = "4.0.0";
-        sha256 = "sha256-+i7jDyRkRm01mfsfz6phXImVn8UBmkVhnvett+1CC+U=";
+        version = "4.1.1";
+        sha256 = "sha256-gKViV0uNl0oudUTpqUVXFtBMngldvIyJFeJGgDHdE4U=";
       };
       beamDeps = [
         katana_code
