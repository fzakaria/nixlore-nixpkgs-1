From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] linux/hardened/patches/6.1: v6.1.131-hardened1 -> v6.1.134-hardened1
Date: Sun, 20 Apr 2025 09:39:12 +0000
Message-ID: <400305.patch.8175dfb53f9b@nixpkgs.nixlore.dev>
In-Reply-To: <400305@nixpkgs.nixlore.dev>
References: <400305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400305/commits/8175dfb53f9bee19298922649401e983e32fee6b
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 698d5b5c6bdc..dee61c485a5b 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -32,12 +32,12 @@
     "6.1": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v6.1.131-hardened1.patch",
-            "sha256": "005qvy3r69cy007fvj7m4b49m3vplndb280p2q72wnk9mpw8axrp",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.1.131-hardened1/linux-hardened-v6.1.131-hardened1.patch"
+            "name": "linux-hardened-v6.1.134-hardened1.patch",
+            "sha256": "12sphlhm7cmgkl0vs8y31k9b38s2x1w389w95qnhax4ff1sc19dz",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.1.134-hardened1/linux-hardened-v6.1.134-hardened1.patch"
         },
-        "sha256": "05jvvv3khadvfgdrv43fcrnm606jk4064a7qivkvnk1vc08gbjj4",
-        "version": "6.1.131"
+        "sha256": "08xx0w5gz7w5hqsnpckmizi1zpg38iwfchj20163ivnxf3fhriv0",
+        "version": "6.1.134"
     },
     "6.12": {
         "patch": {
