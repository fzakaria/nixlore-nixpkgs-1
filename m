From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 6.14-rc3 -> 6.14-rc4
Date: Wed, 26 Feb 2025 16:50:16 +0000
Message-ID: <385302.patch.b1bbb68a26da@nixpkgs.nixlore.dev>
In-Reply-To: <385302@nixpkgs.nixlore.dev>
References: <385302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385302/commits/b1bbb68a26da395c593f74b36803558708b1172d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0f699d34fc9e862cbd31b7c34bd0acb0dea5051)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 2e7a7b73c89d..3af5b4163c6a 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.14-rc3",
-        "hash": "sha256:19w0hzb4bbfsckd189p4fvsm6nhsrsbsrwr9ca2k2gxmdjdyd9hi"
+        "version": "6.14-rc4",
+        "hash": "sha256:04nndjy8jspwmklr1ymcmhxpsg1rxyhbnllrzvr2qyrvxa81lh9p"
     },
     "6.1": {
         "version": "6.1.129",
