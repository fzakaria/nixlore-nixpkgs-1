From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] linux/hardened/patches/6.13: v6.13.7-hardened1 -> v6.13.11-hardened1
Date: Sun, 20 Apr 2025 09:39:14 +0000
Message-ID: <400305.patch.e74548a58c76@nixpkgs.nixlore.dev>
In-Reply-To: <400305@nixpkgs.nixlore.dev>
References: <400305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400305/commits/e74548a58c767e3e7d3d3ee5852cf88d5127d74c
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 2273e99a4b89..57b0ff03f31d 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -52,12 +52,12 @@
     "6.13": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v6.13.7-hardened1.patch",
-            "sha256": "0s0h6z9qxqcfdz14zbaalapl2py7z40hf4p6405f2hy5hajdcxq3",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.13.7-hardened1/linux-hardened-v6.13.7-hardened1.patch"
+            "name": "linux-hardened-v6.13.11-hardened1.patch",
+            "sha256": "1rhvrk5lfrj619dzv8qsjvdnqs4vi66a3vd41g0fz4hpbqqrbj7p",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.13.11-hardened1/linux-hardened-v6.13.11-hardened1.patch"
         },
-        "sha256": "07c08x68fgcsgriss5z8w427h69y52s887vas91jzb5p70hbcf9s",
-        "version": "6.13.7"
+        "sha256": "08gcms4gvh8i30wj9vk27rb7d4yrndprxk1m72dhr1f7lywz2azn",
+        "version": "6.13.11"
     },
     "6.6": {
         "patch": {
