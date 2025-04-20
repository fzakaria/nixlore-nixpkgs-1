From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] linux/hardened/patches/5.4: v5.4.291-hardened1 -> v5.4.292-hardened1
Date: Sun, 20 Apr 2025 09:39:11 +0000
Message-ID: <400305.patch.60ab852022b1@nixpkgs.nixlore.dev>
In-Reply-To: <400305@nixpkgs.nixlore.dev>
References: <400305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400305/commits/60ab852022b17bb64daf2af9c902673b07656772
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index bd1ee77f08ac..698d5b5c6bdc 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -22,12 +22,12 @@
     "5.4": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v5.4.291-hardened1.patch",
-            "sha256": "1i7x7pdmqbrj306jbqv75ij1lq4hvdmw1qnfa4975zyzdd8d0khq",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v5.4.291-hardened1/linux-hardened-v5.4.291-hardened1.patch"
+            "name": "linux-hardened-v5.4.292-hardened1.patch",
+            "sha256": "1w9hpwsf6r9m51hwqp5qmaylb95ll8rwwmijimkhaahd613y4hr2",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v5.4.292-hardened1/linux-hardened-v5.4.292-hardened1.patch"
         },
-        "sha256": "0vpgb3lmhgv5iw9b1z0kqr6vdv44if49marfp5858z3a8yj69bdk",
-        "version": "5.4.291"
+        "sha256": "11dy6zvxnripwr4lfg357wdl70kcg5ljs3wxhz2klqpas60gbjqb",
+        "version": "5.4.292"
     },
     "6.1": {
         "patch": {
