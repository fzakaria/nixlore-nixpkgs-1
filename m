From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] changedetection-io: format
Date: Sat, 04 Jan 2025 11:40:57 +0000
Message-ID: <370831.patch.fc4cb7000ef5@nixpkgs.nixlore.dev>
In-Reply-To: <370831@nixpkgs.nixlore.dev>
References: <370831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370831/commits/fc4cb7000ef5948c743f31383b985795e6d3d196
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ch/changedetection-io/package.nix | 92 ++++++++++---------
 1 file changed, 48 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index bce23a1042fc..797c6096e2d0 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, fetchFromGitHub
-, python3
+{
+  lib,
+  fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -17,47 +18,50 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = true;
 
-  propagatedBuildInputs = with python3.pkgs; [
-    apprise
-    beautifulsoup4
-    brotli
-    babel
-    chardet
-    cryptography
-    dnspython
-    elementpath
-    eventlet
-    feedgen
-    flask
-    flask-compress
-    flask-cors
-    flask-expects-json
-    flask-login
-    flask-paginate
-    flask-restful
-    flask-wtf
-    greenlet
-    inscriptis
-    jinja2
-    jinja2-time
-    jsonpath-ng
-    jq
-    loguru
-    lxml
-    paho-mqtt
-    playwright
-    pyee
-    pyppeteer
-    pytz
-    requests
-    selenium
-    setuptools
-    timeago
-    urllib3
-    validators
-    werkzeug
-    wtforms
-  ] ++ requests.optional-dependencies.socks;
+  propagatedBuildInputs =
+    with python3.pkgs;
+    [
+      apprise
+      beautifulsoup4
+      brotli
+      babel
+      chardet
+      cryptography
+      dnspython
+      elementpath
+      eventlet
+      feedgen
+      flask
+      flask-compress
+      flask-cors
+      flask-expects-json
+      flask-login
+      flask-paginate
+      flask-restful
+      flask-wtf
+      greenlet
+      inscriptis
+      jinja2
+      jinja2-time
+      jsonpath-ng
+      jq
+      loguru
+      lxml
+      paho-mqtt
+      playwright
+      pyee
+      pyppeteer
+      pytz
+      requests
+      selenium
+      setuptools
+      timeago
+      urllib3
+      validators
+      werkzeug
+      wtforms
+    ]
+    ++ requests.optional-dependencies.socks;
 
   # tests can currently not be run in one pytest invocation and without docker
   doCheck = false;
