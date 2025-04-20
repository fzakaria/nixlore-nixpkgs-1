From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] linux/hardened/patches/5.15: v5.15.179-hardened1 -> v5.15.180-hardened1
Date: Sun, 20 Apr 2025 09:39:10 +0000
Message-ID: <400305.patch.73bb96868665@nixpkgs.nixlore.dev>
In-Reply-To: <400305@nixpkgs.nixlore.dev>
References: <400305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400305/commits/73bb9686866594ee62ddd62d3f547bba7865ba79
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 55b35d16ab7e..bd1ee77f08ac 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -12,12 +12,12 @@
     "5.15": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v5.15.179-hardened1.patch",
-            "sha256": "18255w5x7fjx37zdzbmigp641izc5h8fp2h8z7lj33z2mf7gfs9y",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v5.15.179-hardened1/linux-hardened-v5.15.179-hardened1.patch"
+            "name": "linux-hardened-v5.15.180-hardened1.patch",
+            "sha256": "04hbq97adqssmglgs6jw5y8w9mwpmds7v75d9krig35bs0g2wrdq",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v5.15.180-hardened1/linux-hardened-v5.15.180-hardened1.patch"
         },
-        "sha256": "0vqk4wd0cacigz42gigdzbj415hcdn2k2m01yr7k8pcv3rxs86ck",
-        "version": "5.15.179"
+        "sha256": "0ffdy7zhp25z75n49j4rs8fs79icbmz1yy7k3xgcl2p6pfw6h7zm",
+        "version": "5.15.180"
     },
     "5.4": {
         "patch": {
