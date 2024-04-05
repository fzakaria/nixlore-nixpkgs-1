From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] linux/hardened/patches/6.8: init at 6.8.7-hardened1
Date: Fri, 05 Apr 2024 14:25:51 +0000
Message-ID: <301858.patch.76232672e7f8@nixpkgs.nixlore.dev>
In-Reply-To: <301858@nixpkgs.nixlore.dev>
References: <301858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301858/commits/76232672e7f80c547fd9d2c2fbc91922258a44e7
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 9b5cf09294ee..a269e889ea82 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -78,5 +78,15 @@
         },
         "sha256": "1lrp7pwnxnqyy8c2l4n4nz997039gbnssrfm8ss8kl3h2c7fr2g4",
         "version": "6.7.6"
+    },
+    "6.8": {
+        "patch": {
+            "extra": "-hardened1",
+            "name": "linux-hardened-6.8.7-hardened1.patch",
+            "sha256": "1w53p584nffk9ld6kdd9d95v5ldv1b8c9cq5gm22f9hvcz4s9wcs",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.8.7-hardened1/linux-hardened-6.8.7-hardened1.patch"
+        },
+        "sha256": "1bigq9my88d9xh647hgsy8gzval7p06hhacpxaqb71sfmwgil799",
+        "version": "6.8.7"
     }
 }
