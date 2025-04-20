From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] linux/hardened/patches/6.12: v6.12.19-hardened1 -> v6.12.23-hardened1
Date: Sun, 20 Apr 2025 09:39:13 +0000
Message-ID: <400305.patch.c7be2ad43eb0@nixpkgs.nixlore.dev>
In-Reply-To: <400305@nixpkgs.nixlore.dev>
References: <400305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400305/commits/c7be2ad43eb0f4adfacb456a46d8699ddb3a70f5
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index dee61c485a5b..2273e99a4b89 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -42,12 +42,12 @@
     "6.12": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v6.12.19-hardened1.patch",
-            "sha256": "1f78k1bns49gfb8ari5jg5wkfai206nfpsnwj0y5h5yrjg0x8sx8",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.19-hardened1/linux-hardened-v6.12.19-hardened1.patch"
+            "name": "linux-hardened-v6.12.23-hardened1.patch",
+            "sha256": "1y15x5i4rgag7adkkznjv5xzwk32xbrgx4n33j8cjnmzmir85xc9",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.23-hardened1/linux-hardened-v6.12.23-hardened1.patch"
         },
-        "sha256": "0cb5ri6xsd9fyf0s48xrrsbhqzbgjd0iddnid6qk8i60prbz0fyp",
-        "version": "6.12.19"
+        "sha256": "0jbps9sr4bpg4ym6vjib33lfjqjh09azh39ck7v7zsyyz0259nfq",
+        "version": "6.12.23"
     },
     "6.13": {
         "patch": {
