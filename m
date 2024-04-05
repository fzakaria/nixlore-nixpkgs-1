From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] linux/hardened/patches/5.4: 5.4.271-hardened1 -> 5.4.274-hardened1
Date: Fri, 05 Apr 2024 14:25:48 +0000
Message-ID: <301858.patch.22abf6748126@nixpkgs.nixlore.dev>
In-Reply-To: <301858@nixpkgs.nixlore.dev>
References: <301858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301858/commits/22abf6748126330d1cf1eb4f2123b38345d61e58
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 9a06a3369898..6183a73597bf 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -32,12 +32,12 @@
     "5.4": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.4.271-hardened1.patch",
-            "sha256": "0rw5il7885d0d3k2hmh46541svib6rp32g00fcl5bw37ydmq3z8b",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.271-hardened1/linux-hardened-5.4.271-hardened1.patch"
+            "name": "linux-hardened-5.4.274-hardened1.patch",
+            "sha256": "08b2dn33l7iwswljsaz1byd6s10h6r3wkc5pcxw7w2gxzibhh1hp",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.274-hardened1/linux-hardened-5.4.274-hardened1.patch"
         },
-        "sha256": "0l2qv4xlhnry9crs90rkihsxyny6jz8kxw08bfad7nys9hrn3g6d",
-        "version": "5.4.271"
+        "sha256": "1m4yyyv48mfkzhqms88dv1jf39zsfp88az5zpqynmm1wlhhv9iza",
+        "version": "5.4.274"
     },
     "6.1": {
         "patch": {
