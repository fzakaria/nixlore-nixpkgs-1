From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/72] Update README.md
Date: Tue, 01 Apr 2025 12:36:39 +0000
Message-ID: <395161.patch.c85cdcf8c5a0@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/c85cdcf8c5a0df9fb01ae08247064ff613a13c01
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/README.md b/README.md
index c5432efeacff..60d53243bc36 100644
--- a/README.md
+++ b/README.md
@@ -2,7 +2,9 @@
 WFS (WiiU File System) Tools based on [wfslib](https://github.com/koolkdev/wfslib)
 
 ## Status
-![Build](https://github.com/koolkdev/wfs-tools/actions/workflows/build.yml/badge.svg)
+[![Build status](https://img.shields.io/github/workflow/status/koolkdev/wfs-tools/Build.svg?style=flat&logo=github)](https://github.com/koolkdev/wfs-tools/actions)
+[![Github stats](https://img.shields.io/github/downloads/koolkdev/wfslib/total.svg?style=flat&logo=github)](https://github.com/koolkdev/wfs-tools/releases)
+[![Latest release](https://img.shields.io/github/release-pre/koolkdev/wfs-tools?style=flat&logo=github)](https://github.com/koolkdev/wfs-tools/releases)
 
 ## Usage
 
@@ -21,7 +23,7 @@ Allowed options:
   --dump-path arg (=/)  directory to dump (default: "/")
   --mlc                 device is mlc (default: device is usb)
   --usb                 device is usb
-  --verbose              verbose output
+  --verbose             verbose output
 ```
 
 ### wfs-file-injector
