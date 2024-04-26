From: "500InternalError" <ll525525@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 6.9-rc4 -> 6.9-rc5
Date: Fri, 26 Apr 2024 13:51:56 +0000
Message-ID: <306985.patch.2ea8a597acec@nixpkgs.nixlore.dev>
In-Reply-To: <306985@nixpkgs.nixlore.dev>
References: <306985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306985/commits/2ea8a597acec570c658f781fb141d441882d58f4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6cfb1f68682e405ef86a0207b48a0edff10f560a)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 09653f6d62a0..50b94b26faa0 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.9-rc4",
-        "hash": "sha256:11wpak03nv9cg00jiyfrk21p7mzka553ih2c2dxr0ridig6mj8b3"
+        "version": "6.9-rc5",
+        "hash": "sha256:1rk369sz6a4m1bm7zzxj8bpdma7rgybmx8frd54kp2l5mjp7brrp"
     },
     "6.5": {
         "version": "6.5.13",
