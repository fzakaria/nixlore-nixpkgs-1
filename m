From: "Jean-Luc Jox" <jeanluc.jox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upbound-main: 0.38.0-0.rc.0.29.g59359e0 -> 0.39.0-0.rc.0.12.gfb799fcb
Date: Fri, 14 Feb 2025 06:04:01 +0000
Message-ID: <381961.patch.865e59a39617@nixpkgs.nixlore.dev>
In-Reply-To: <381961@nixpkgs.nixlore.dev>
References: <381961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381961/commits/865e59a39617bc81f8aeb6efc32fdb29468ab957
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upbound/sources-main.json | 34 +++++++++++------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/up/upbound/sources-main.json b/pkgs/by-name/up/upbound/sources-main.json
index a99993068f14..cc6a2c1e4937 100644
--- a/pkgs/by-name/up/upbound/sources-main.json
+++ b/pkgs/by-name/up/upbound/sources-main.json
@@ -8,38 +8,38 @@
   "fetchurlAttrSet": {
     "docker-credential-up": {
       "aarch64-darwin": {
-        "hash": "sha256-3fx/wjBoFxmeo55QbRw9cl4GFCFehGpZeVAw1bvooSk=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/docker-credential-up/darwin_arm64.tar.gz"
+        "hash": "sha256-Lb/PxAkuJsBit7e+k71kFbzSvkM1f+TBhHlXGwrOfjk=",
+        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.1.4.g69633333/bundle/docker-credential-up/darwin_arm64.tar.gz"
       },
       "aarch64-linux": {
-        "hash": "sha256-FeF7D8WLpK8S6b7QCLaOI7Dm2EzbDqJVp9tfh13BJuU=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/docker-credential-up/linux_arm64.tar.gz"
+        "hash": "sha256-fpC2GQnILAuBFWC2SbwEF5dtNlgtyOHzPDh0aNxjhPM=",
+        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.1.4.g69633333/bundle/docker-credential-up/linux_arm64.tar.gz"
       },
       "x86_64-darwin": {
-        "hash": "sha256-00y9wGMwu5ZsTzlNkSvdwEse5eV4xzLiwQjgSTnmW5w=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/docker-credential-up/darwin_amd64.tar.gz"
+        "hash": "sha256-fY9wg+HYZ8GLBV0NK6lLW8D8E9bmm1oFrJgbW7oh8ck=",
+        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.1.4.g69633333/bundle/docker-credential-up/darwin_amd64.tar.gz"
       },
       "x86_64-linux": {
-        "hash": "sha256-oObO/T/2yOFDaNVJGQCqna130Tyx/sEOCAQMDYhVlNI=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/docker-credential-up/linux_amd64.tar.gz"
+        "hash": "sha256-mSXuxnpGKw1K7TDSofkVHxutryNsbtBZfDCzvzj1LKc=",
+        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.1.4.g69633333/bundle/docker-credential-up/linux_amd64.tar.gz"
       }
     },
     "up": {
       "aarch64-darwin": {
-        "hash": "sha256-Bf6O6rsth3D5h5olxqHxULuxxPtNhxP+gN69mJnlQTg=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/up/darwin_arm64.tar.gz"
+        "hash": "sha256-t3+rLMVKUfLZe2WMB11Vn8udTcYHDPiK36MlPfFHHaE=",
+        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.1.4.g69633333/bundle/up/darwin_arm64.tar.gz"
       },
       "aarch64-linux": {
-        "hash": "sha256-svTHCjw2ZrTEscNpizOmg9leQAbzhWcPfst3nMUhUXg=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/up/linux_arm64.tar.gz"
+        "hash": "sha256-qiBaAN4QLV6Lt20U01xA60tQ5iS5ugbM7Da0rVYCX14=",
+        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.1.4.g69633333/bundle/up/linux_arm64.tar.gz"
       },
       "x86_64-darwin": {
-        "hash": "sha256-1LxqRHQjNlRFTGhEyOR9uW407LkqdpVjB3w57hNT/Zk=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/up/darwin_amd64.tar.gz"
+        "hash": "sha256-3abcm/+Oc0KUc9kmJoXK3Lx7jFPVisXuSsHMv1eeYf4=",
+        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.1.4.g69633333/bundle/up/darwin_amd64.tar.gz"
       },
       "x86_64-linux": {
-        "hash": "sha256-ZLjhD7uCpBURYozX1IjUTJDzPuKFedIZQhRvMqMMsLY=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/up/linux_amd64.tar.gz"
+        "hash": "sha256-tRfyGsoQ1FMtC4GEnVuSCfk3Pcr3F6wJCIE11DMWeVw=",
+        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.1.4.g69633333/bundle/up/linux_amd64.tar.gz"
       }
     }
   },
@@ -49,5 +49,5 @@
     "x86_64-darwin",
     "x86_64-linux"
   ],
-  "version": "0.38.0-0.rc.0.29.g59359e0"
+  "version": "0.38.0-0.rc.1.4.g69633333"
 }
