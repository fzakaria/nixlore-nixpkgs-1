From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/kernels-org.json: remove 6.4
Date: Mon, 16 Oct 2023 09:54:40 +0000
Message-ID: <261368.patch.10ca11b73fda@nixpkgs.nixlore.dev>
In-Reply-To: <261368@nixpkgs.nixlore.dev>
References: <261368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261368/commits/10ca11b73fda0f177697556870cc8b0b5053080a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can do this now that it's gone from the table on
<https://kernel.org/>, because the update script won't keep trying to
put it back any more.

This should stop the hardened update script from trying to reintroduce
6.4 as well.
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 31f3908dab63..f7df2a21ad85 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -7,10 +7,6 @@
         "version": "6.5.7",
         "hash": "sha256:135v3y2vgc83dca4xi7q52wqi4dkfal74k1y73jwzj85h12fl28d"
     },
-    "6.4": {
-        "version": "6.4.16",
-        "hash": "sha256:0zgj1z97jyx7wf12zrnlcp0mj4cl43ais9qsy6dh1jwylf2fq9ln"
-    },
     "6.1": {
         "version": "6.1.57",
         "hash": "sha256:1ccidrxswblxw9yaa45y6ds16pc7647f6fz36xxxhljivhyzxszr"
