From: "Zoom" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Kernel: update testing to 6.11-rc5
Date: Mon, 26 Aug 2024 22:06:59 +0000
Message-ID: <337574.patch.49cc3841743a@nixpkgs.nixlore.dev>
In-Reply-To: <337574@nixpkgs.nixlore.dev>
References: <337574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337574/commits/49cc3841743a92d9af27e65d6a2fb094c7864581
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `linuxPackages_testing` from 6.11-rc4 to 6.11-rc5

(cherry picked from commit 48e00dda260902c86a948e7003fd655f22bf59f3)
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
