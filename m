From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] linux/hardened/patches/6.6: 6.6.21-hardened1 -> 6.6.28-hardened1
Date: Fri, 05 Apr 2024 14:25:50 +0000
Message-ID: <301858.patch.3061446dba82@nixpkgs.nixlore.dev>
In-Reply-To: <301858@nixpkgs.nixlore.dev>
References: <301858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301858/commits/3061446dba823e633e8a46ee07b7ae813e6fa7c1
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 28b8e8e9f979..9b5cf09294ee 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -62,12 +62,12 @@
     "6.6": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-6.6.21-hardened1.patch",
-            "sha256": "0k35s5pj92lvfp6kw3isg78zc3gijsg0xbzcyvxdkmhzaq8j6i1i",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.6.21-hardened1/linux-hardened-6.6.21-hardened1.patch"
+            "name": "linux-hardened-6.6.28-hardened1.patch",
+            "sha256": "01gk060mxhfd5228dr2fxr6wm2hcbx23lka19j6rlhq2pg77mi01",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.6.28-hardened1/linux-hardened-6.6.28-hardened1.patch"
         },
-        "sha256": "0mz420w99agr7jv1jgqfr4fjhzbv005xif086sqx556s900l62zf",
-        "version": "6.6.21"
+        "sha256": "151kdpp25fcl5qki138jxl90h9iyk5rk0kp2xamadnz72gnid1w1",
+        "version": "6.6.28"
     },
     "6.7": {
         "patch": {
