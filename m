From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 6.14-rc4 -> 6.14-rc5
Date: Mon, 03 Mar 2025 19:21:24 +0000
Message-ID: <386810.patch.7c7f936e76ab@nixpkgs.nixlore.dev>
In-Reply-To: <386810@nixpkgs.nixlore.dev>
References: <386810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386810/commits/7c7f936e76ab21c0f3f669df2ab929a02d702a24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b27ad3ad956e3244c7aa3d15a5b52394e4fc47e)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index a2ea7145804e..8ad52bd6691b 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.14-rc4",
-        "hash": "sha256:04nndjy8jspwmklr1ymcmhxpsg1rxyhbnllrzvr2qyrvxa81lh9p"
+        "version": "6.14-rc5",
+        "hash": "sha256:18lwpf9z45dfvcbnfrbkl5s2m00cb7r9anxlr2kmwf11xmxg5pax"
     },
     "6.1": {
         "version": "6.1.129",
