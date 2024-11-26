From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] apple-sdk_15: 15.0 -> 15.1
Date: Tue, 26 Nov 2024 23:14:35 +0000
Message-ID: <359460.patch.410f1900c4ef@nixpkgs.nixlore.dev>
In-Reply-To: <359460@nixpkgs.nixlore.dev>
References: <359460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359460/commits/410f1900c4ef77045f9ff9e23a79682a92248a1a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../metadata/apple-oss-lockfile.json          | 52 +++++++++----------
 .../ap/apple-sdk/metadata/versions.json       |  6 +--
 2 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ap/apple-sdk/metadata/apple-oss-lockfile.json b/pkgs/by-name/ap/apple-sdk/metadata/apple-oss-lockfile.json
index e68c2643ab7c..06fe4f4bc15c 100644
--- a/pkgs/by-name/ap/apple-sdk/metadata/apple-oss-lockfile.json
+++ b/pkgs/by-name/ap/apple-sdk/metadata/apple-oss-lockfile.json
@@ -711,7 +711,7 @@
       "version": "10063.101.15"
     }
   },
-  "15.0": {
+  "15.1": {
     "CarbonHeaders": {
       "hash": "sha256-nIPXnLr21yVnpBhx9K5q3l/nPARA6JL/dED08MeyhP8=",
       "version": "18.1"
@@ -761,12 +761,12 @@
       "version": "598"
     },
     "IOHIDFamily": {
-      "hash": "sha256-4hIztdbKpoC0VrRVwZkoCZuByyTGw02lrrcFDBAXyko=",
-      "version": "2102.0.6"
+      "hash": "sha256-KNK9naYq18crQ9F7MV5hocZXbyJMGeqJi6RE/UMbHoQ=",
+      "version": "2102.40.2"
     },
     "IOKitUser": {
-      "hash": "sha256-ytMma1ft1fKjCvP0SKdwnVonPEixzthoCR7ML94/pLE=",
-      "version": "100140.0.6"
+      "hash": "sha256-4vsZqKNdr+AV6S/va4dvEEQxp3XLO81fVByL945ZuP4=",
+      "version": "100140.40.4"
     },
     "IONetworkingFamily": {
       "hash": "sha256-gZ7Dkk4Iu7AV9K2ioqSeJ1W7bTNxv77bmT18iv3ljLg=",
@@ -777,16 +777,16 @@
       "version": "93"
     },
     "IOStorageFamily": {
-      "hash": "sha256-W9H3jzaXLvAb0cziHBpNo5Iom7c7H5bg4MxQIhIsefc=",
-      "version": "317"
+      "hash": "sha256-tjzvlJYVjSTG7oF3AhHgCASKax1fYjOBAxcsrKh/urY=",
+      "version": "317.40.2"
     },
     "IOUSBFamily": {
       "hash": "sha256-Z0E3TfKP49toYo1Fo9kElRap8CZ+mVDHy5RIexgJTpA=",
       "version": "630.4.5"
     },
     "Libc": {
-      "hash": "sha256-1t+e8DQUmsrmr1f6QUU4uUm/el3G7EOL+vUO28srPAM=",
-      "version": "1669.0.4"
+      "hash": "sha256-2JeKlE5Yr6kNMc4wKdLpj2uhrEEYtVgM311uPGN5jy0=",
+      "version": "1669.40.2"
     },
     "Libinfo": {
       "hash": "sha256-D7JMCakQVCQ9j2zUHQSGB8zZcHD6azwYY3bsJU0JfEE=",
@@ -813,28 +813,28 @@
       "version": "146"
     },
     "Security": {
-      "hash": "sha256-ptS/IESkJmbcO3H+v6mmN2jvH2mfLXi+fMQfGCLSt7M=",
-      "version": "61439.1.1"
+      "hash": "sha256-46x8urUj38KNNiMZOPb/eYTerA4weSDibw3/y+LJV8E=",
+      "version": "61439.41.1.0.1"
     },
     "architecture": {
       "hash": "sha256-PRNUrhzSOrwmxSPkKmV0LV7yEIik65sdkfKdBqcwFhU=",
       "version": "282"
     },
     "configd": {
-      "hash": "sha256-Wks7d0Kere6YYPJar593ZSC5bbkyKcaTxrHK6Ah6u0c=",
-      "version": "1345"
+      "hash": "sha256-NQut+jB+8tzOpZ9bJaNwNm7OsdarSOrUQnVG8eO38no=",
+      "version": "1347.40.1"
     },
     "copyfile": {
-      "hash": "sha256-lIhl5sr1gewIHkh10hD+H/I7MVPzlHlONGRMOO7OZuA=",
-      "version": "213"
+      "hash": "sha256-Vz1fo4p2b6S8xfyDPu1FNgMkH1aX0tkpXCZkdzkRdq0=",
+      "version": "213.40.2"
     },
     "dtrace": {
       "hash": "sha256-S0gI+9eTcuZkh0FWmTmZ+AhZ4qoSdnUb5GTp1melk9A=",
       "version": "409"
     },
     "dyld": {
-      "hash": "sha256-q0GN5+4mW8Yxer0XxhlLK7JRM4JDoxeSFDRzbZ738lw=",
-      "version": "1231.3"
+      "hash": "sha256-W7yAS8qLvOGjV/ua65thiYyuuafW9O0577uDQ6C0Em8=",
+      "version": "1235.2"
     },
     "eap8021x": {
       "hash": "sha256-2FdEb76KBbCAl2iwly4c1Xstar53O8qgGdN/3WXO23U=",
@@ -842,7 +842,7 @@
     },
     "hfs": {
       "hash": "sha256-utmIFAW7Gdbbj71oZnHSaTUse9cIN3ZSfXyFTmuxnc4=",
-      "version": "672"
+      "version": "674"
     },
     "launchd": {
       "hash": "sha256-8mW9bnuHmRXCx9py8Wy28C5b2QPICW0rlAps5njYa00=",
@@ -857,8 +857,8 @@
       "version": "1502.0.1"
     },
     "libmalloc": {
-      "hash": "sha256-tFaYSvebk4uIIPu/46eMp6QnwiO/SmShjUoFnJjnmsc=",
-      "version": "646.0.13"
+      "hash": "sha256-UV7G1RHZsQPwlPFMREGcb8nwk0J8KVZKTn2ZpDIrZXU=",
+      "version": "646.40.3"
     },
     "libplatform": {
       "hash": "sha256-U3TRUGBxuspEPfzdsd+53Kh8E9GmceMhsxxXuQbcdcc=",
@@ -869,12 +869,12 @@
       "version": "535"
     },
     "mDNSResponder": {
-      "hash": "sha256-w+Pw/VsHl8hkDiS7EEEYKp9P2NVwu8NSVPSn2U15vHM=",
-      "version": "2559.1.1"
+      "hash": "sha256-27sZ7PorDWeS9m/d1b3d3j3ItnJqLinU/Tefs4Tpu70=",
+      "version": "2559.40.32"
     },
     "objc4": {
-      "hash": "sha256-Z9UAm/hjjO2K0c7ag/ws4e/Y2nKOWnObPgp4HUZe+W4=",
-      "version": "928.2"
+      "hash": "sha256-uBFS5extMQkXAXJfPtPlBYAQpz+zsRHQnEaLpDOcYGM=",
+      "version": "928.3"
     },
     "ppp": {
       "hash": "sha256-8+QUA79sHf85yvGSPE9qCmGsrZDT3NZnbgZVroJw/Hg=",
@@ -885,8 +885,8 @@
       "version": "75"
     },
     "xnu": {
-      "hash": "sha256-9cFPrWtTpCb02YrvKX1KWoExoH2VjPdOBU4dscmKL4A=",
-      "version": "11215.1.10"
+      "hash": "sha256-y/pyPsUdS8EfwpNe6Jf7rRdAu+HqdjVkMEnOZe8cMh0=",
+      "version": "11215.41.3"
     }
   }
 }
diff --git a/pkgs/by-name/ap/apple-sdk/metadata/versions.json b/pkgs/by-name/ap/apple-sdk/metadata/versions.json
index 5a444c2c4eaa..d78d0d8341aa 100644
--- a/pkgs/by-name/ap/apple-sdk/metadata/versions.json
+++ b/pkgs/by-name/ap/apple-sdk/metadata/versions.json
@@ -20,8 +20,8 @@
     "hash": "sha256-QozDiwY0Czc0g45vPD7G4v4Ra+3DujCJbSads3fJjjM="
   },
   "15": {
-    "url": "https://swcdn.apple.com/content/downloads/33/46/042-32691-A_3MH7S3118O/3dblccqo9ws17dc5lk3hojfbt3s74q0ql6/CLTools_macOSNMOS_SDK.pkg",
-    "version": "15.0",
-    "hash": "sha256-JhaAPyfX46D+9sematdAYAORw40JP3xvleWRz7Hj/1s="
+    "url": "https://swcdn.apple.com/content/downloads/11/35/072-09868-A_MV12BN8ZMY/q79fc0dmee3a9w0l9553p3zbykg2pyn8oh/CLTools_macOSNMOS_SDK.pkg",
+    "version": "15.1",
+    "hash": "sha256-/+MMN07nEoyQKX9L7aUKDl6OsZlZmvJBfkUKB4LhxJQ="
   }
 }
