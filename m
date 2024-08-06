From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala-cli: 1.4.1 -> 1.4.2
Date: Tue, 06 Aug 2024 12:11:19 +0000
Message-ID: <332709.patch.485071087585@nixpkgs.nixlore.dev>
In-Reply-To: <332709@nixpkgs.nixlore.dev>
References: <332709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332709/commits/4850710875852c5234a233da386a5c913532b467
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/scala-cli/sources.json        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scala-cli/sources.json b/pkgs/development/tools/build-managers/scala-cli/sources.json
index 743aa87325f3..cb4dacb97390 100644
--- a/pkgs/development/tools/build-managers/scala-cli/sources.json
+++ b/pkgs/development/tools/build-managers/scala-cli/sources.json
@@ -1,21 +1,21 @@
 {
-  "version": "1.4.1",
+  "version": "1.4.2",
   "assets": {
     "aarch64-darwin": {
       "asset": "scala-cli-aarch64-apple-darwin.gz",
-      "sha256": "08w3xvh62faiaw5ma5nwayf5j0382llmaq9kn9xvxc9csnpwmn6m"
+      "sha256": "0nvffkb8hz3fa1qrs93frh0djj36ygxb6m754jissq9jrjffaq3l"
     },
     "aarch64-linux": {
       "asset": "scala-cli-aarch64-pc-linux.gz",
-      "sha256": "000k2nxh9qa20l5xblrawqmy6qf5i0ad59g2l4iblplflzw6lv8h"
+      "sha256": "17piihmf9i0ja5xrfxmrh036q7x83g99pbwdm41arbx6h8x0kkbd"
     },
     "x86_64-darwin": {
       "asset": "scala-cli-x86_64-apple-darwin.gz",
-      "sha256": "1p7krdi3p0n82f27ap7scy7ka42xbvzqb3kk88lghdkcrlwvwdyp"
+      "sha256": "0q6qyyd706jpkbyd43ldgddhng07vvn2ixgkgv9a5pn88kvfq15y"
     },
     "x86_64-linux": {
       "asset": "scala-cli-x86_64-pc-linux.gz",
-      "sha256": "02zxn516v507r9hyglb6cmd3l9lmgy7pqrwgxqgmckibnghgxbqz"
+      "sha256": "1pq5gk709mq7xjjgxxvmjjzv1pvcwhb91w4dij64f3lv5daay8ql"
     }
   }
 }
