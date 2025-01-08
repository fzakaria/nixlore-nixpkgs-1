From: "Chris Marchesi" <chrism@vancluevertech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lesspipe: 2.11 -> 2.14
Date: Wed, 08 Jan 2025 21:14:47 +0000
Message-ID: <372222.patch.94afd46eef42@nixpkgs.nixlore.dev>
In-Reply-To: <372222@nixpkgs.nixlore.dev>
References: <372222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372222/commits/94afd46eef42894d7e30ddc1acfe967eb1bfb5a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25a67472e183b4e62a051f637b302d3f2a9dcd0a)
---
 pkgs/by-name/le/lesspipe/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lesspipe/package.nix b/pkgs/by-name/le/lesspipe/package.nix
index f3eeed022c62..3124d58d20fc 100644
--- a/pkgs/by-name/le/lesspipe/package.nix
+++ b/pkgs/by-name/le/lesspipe/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lesspipe";
-  version = "2.11";
+  version = "2.14";
 
   src = fetchFromGitHub {
     owner = "wofr06";
     repo = "lesspipe";
     rev = "v${version}";
-    hash = "sha256-jJrKiRdrargk0JzcPWxBZGyOpMfTIONHG8HNRecazVo=";
+    hash = "sha256-SEFyiKxfKC2Rx5tQ2OK8zEiCBFex2kZUY/vnnDsdCoc=";
   };
 
   nativeBuildInputs = [
@@ -121,6 +121,7 @@ stdenv.mkDerivation rec {
             "lynx"
             "elinks"
             "html2text"
+            "xmq"
             "dtc"
             "pdftotext"
             "pdftohtml"
@@ -137,7 +138,6 @@ stdenv.mkDerivation rec {
             "xlscat"
             "odt2txt"
             "wvText"
-            "antiword"
             "catdoc"
             "broken_catppt"
             "sxw2txt"
@@ -157,9 +157,11 @@ stdenv.mkDerivation rec {
             "plutil"
             "id3v2"
             "csvlook"
+            "csvtable"
             "jq"
             "zlib-flate"
             "lessfilter"
+            "snap"
           ]
           ++ lib.optional (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) [
             # resholve only identifies this on darwin/bsd
