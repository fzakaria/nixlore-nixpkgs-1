From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] linux_testing: 6.10-rc7 -> 6.11-rc1
Date: Tue, 20 Aug 2024 03:59:17 +0000
Message-ID: <335981.patch.8ba21cd808b6@nixpkgs.nixlore.dev>
In-Reply-To: <335981@nixpkgs.nixlore.dev>
References: <335981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335981/commits/8ba21cd808b64d4bdc78669dc4004db86b1fe0df
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6f1fbbf3351e6a35672e20b1c2080b2d712c5ad)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 4ff1bd6a23db..e7150612fbe1 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.10-rc7",
-        "hash": "sha256:0i29ga9lzqd4zcsbr4bbb122i8nyfhcalihnq3bgsg04dwb36s19"
+        "version": "6.11-rc1",
+        "hash": "sha256:0c9an2xlils8lk9yx883jb3li6ylj4k1jpbqp5k0z71xifa5fxb1"
     },
     "6.1": {
         "version": "6.1.103",
