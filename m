From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] linux/hardened/patches/6.6: v6.6.83-hardened1 -> v6.6.87-hardened1
Date: Sun, 20 Apr 2025 09:39:15 +0000
Message-ID: <400305.patch.0b3d76ff891c@nixpkgs.nixlore.dev>
In-Reply-To: <400305@nixpkgs.nixlore.dev>
References: <400305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400305/commits/0b3d76ff891ccda755639c1d31fc95e533adf7b5
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 57b0ff03f31d..9ed3e184b10b 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -62,11 +62,11 @@
     "6.6": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v6.6.83-hardened1.patch",
-            "sha256": "0wzgkj4ypa3clbzq40jkm3qjhbnj8wj48wc9vxx8v15gl4rppgga",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.6.83-hardened1/linux-hardened-v6.6.83-hardened1.patch"
+            "name": "linux-hardened-v6.6.87-hardened1.patch",
+            "sha256": "0djz9yav55vfzlmjrpmq6mj0xjj07p6cx9rjnqd3ch6bpim170sq",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.6.87-hardened1/linux-hardened-v6.6.87-hardened1.patch"
         },
-        "sha256": "0262q81mwhy8plql8hnnfvagp460vfl127kaayya113l7gkbnjw9",
-        "version": "6.6.83"
+        "sha256": "1iks6msk4cajyy0khyhrwsdl123hr81n67xzdnhlgg6dvb1famw9",
+        "version": "6.6.87"
     }
 }
