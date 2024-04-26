From: "500InternalError" <ll525525@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 6.9-rc4 -> 6.9-rc5
Date: Fri, 26 Apr 2024 06:50:39 +0000
Message-ID: <306920.patch.6cfb1f68682e@nixpkgs.nixlore.dev>
In-Reply-To: <306920@nixpkgs.nixlore.dev>
References: <306920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306920/commits/6cfb1f68682e405ef86a0207b48a0edff10f560a
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 50e6512b15e6..4ed2f457dba9 100644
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
     "6.1": {
         "version": "6.1.87",
