From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] linux_6_6: 6.6.40 -> 6.6.41
Date: Thu, 18 Jul 2024 13:47:33 +0000
Message-ID: <328179.patch.d63fd8f56969@nixpkgs.nixlore.dev>
In-Reply-To: <328179@nixpkgs.nixlore.dev>
References: <328179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328179/commits/d63fd8f569695f65f8cd7f7247e2076a657618f4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index ea5facdff52a..186cea84d0c6 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -24,8 +24,8 @@
         "hash": "sha256:109mk4zscm8611xs3bchnr94gasvw3vxsi6zhp3f2y132g670aq6"
     },
     "6.6": {
-        "version": "6.6.40",
-        "hash": "sha256:0f7mmw5pzd174376m7r928xbi9mdcla0vy6plq0xdf2mq01kqfjw"
+        "version": "6.6.41",
+        "hash": "sha256:1vrjw0yhzmmnbrxyzjrfyz1s8bixciv1ly9pkgcqbasqh5brrjcy"
     },
     "6.8": {
         "version": "6.8.12",
