From: "wahtique" <william.veal-phan@ik.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala-cli: 1.6.2 -> 1.7.0
Date: Tue, 11 Mar 2025 17:31:10 +0000
Message-ID: <389027.patch.7c33a5965a08@nixpkgs.nixlore.dev>
In-Reply-To: <389027@nixpkgs.nixlore.dev>
References: <389027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389027/commits/7c33a5965a0833d85970b625798f935997c55743
X-GitHub-Login: wahtique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/scala-cli/sources.json        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scala-cli/sources.json b/pkgs/development/tools/build-managers/scala-cli/sources.json
index 381f50754913..1b433498dac1 100644
--- a/pkgs/development/tools/build-managers/scala-cli/sources.json
+++ b/pkgs/development/tools/build-managers/scala-cli/sources.json
@@ -1,21 +1,21 @@
 {
-  "version": "1.6.2",
+  "version": "1.7.0",
   "assets": {
     "aarch64-darwin": {
       "asset": "scala-cli-aarch64-apple-darwin.gz",
-      "sha256": "039cprk224i1vszk86vhxg6rz637smrrnfbz449sy7pk6qlzq7xi"
+      "sha256": "0hg0fsd43ncdvybdnvk47n3x50kyb55wh5j0z9z24caa08j25i55"
     },
     "aarch64-linux": {
       "asset": "scala-cli-aarch64-pc-linux.gz",
-      "sha256": "1p0vf33m0nrb8s6hhm4c931ialp20v37w2v7m3f46w11s4hmk6qj"
+      "sha256": "0xcmkbhxvbmj35n315fbsvzvc7ycibpqjaspqimkgff2q6i3dwqb"
     },
     "x86_64-darwin": {
       "asset": "scala-cli-x86_64-apple-darwin.gz",
-      "sha256": "1y9x84s7k8lcnb074q0pljjcgr8in2ll7lqxfwh5yrapxzjm7jh8"
+      "sha256": "1yr4ma98111gc0c9bdxby4nvfjgv8y05h9vnihxgiqjif9930vms"
     },
     "x86_64-linux": {
       "asset": "scala-cli-x86_64-pc-linux.gz",
-      "sha256": "15xx7ijj7cahhkzn5knnx3kcc2rrycshhqfk24l73lf0j2b5gzhf"
+      "sha256": "0nxi9a2g9h60gsgbjgi3g54picrljwik4iazkgpmnravrzl9rqq7"
     }
   }
 }
