From: "Zoom" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Kernel: update testing to 6.11-rc5
Date: Sun, 25 Aug 2024 12:02:54 +0000
Message-ID: <337229.patch.cf27cabdcc8b@nixpkgs.nixlore.dev>
In-Reply-To: <337229@nixpkgs.nixlore.dev>
References: <337229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337229/commits/cf27cabdcc8bceec39f01c902c28eb34beb152ed
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `linuxPackages_testing` from 6.11-rc4 to 6.11-rc5
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index ca7ec693fc00..949ad2eef5ad 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.11-rc4",
-        "hash": "sha256:1cjvsmnnzm2gc8m56jbn07r8zfz6b96701njhy2bbd4a800zx1hi"
+        "version": "6.11-rc5",
+        "hash": "sha256:06qq6y7cryq0xy4b68ky2hr44cw2nqhbna0dbzfbmr9d5sh9c0gn"
     },
     "6.1": {
         "version": "6.1.106",
