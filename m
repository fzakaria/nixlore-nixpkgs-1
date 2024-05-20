From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] linux/hardened/patches/6.1: 6.1.90-hardened1 -> 6.1.91-hardened1
Date: Mon, 20 May 2024 21:16:38 +0000
Message-ID: <313236.patch.6b5fc5d73063@nixpkgs.nixlore.dev>
In-Reply-To: <313236@nixpkgs.nixlore.dev>
References: <313236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313236/commits/6b5fc5d730633d8fdbadf145ed6e9886d67f427d
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index df22192fa4ea..1545f8e0bbd2 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -42,12 +42,12 @@
     "6.1": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-6.1.90-hardened1.patch",
-            "sha256": "1wjckrv0p7phai6ian39kl0rpmzvrzz10bi92xgdq8hhsbp2p3fk",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.1.90-hardened1/linux-hardened-6.1.90-hardened1.patch"
+            "name": "linux-hardened-6.1.91-hardened1.patch",
+            "sha256": "0rsrsrzjwiwkhr0hhcf1h56g5a0ymwl4h20452s2h7jvh2l8gi6j",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.1.91-hardened1/linux-hardened-6.1.91-hardened1.patch"
         },
-        "sha256": "07cfg0chssvpc4mqls3aln6s4lqjp6k4x2n63wndmkjgfqpdg8w3",
-        "version": "6.1.90"
+        "sha256": "1v2d5syxwwqlhvjzxk003qz9sr18r0n8dgg976vbi492r9iww2l8",
+        "version": "6.1.91"
     },
     "6.6": {
         "patch": {
