From: "Jean-Luc Jox" <jeanluc.jox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upbound-main: 0.38.0-0.rc.0.29.g59359e0 -> 0.39.0-0.rc.0.12.gfb799fcb
Date: Mon, 17 Feb 2025 02:04:45 +0000
Message-ID: <382718.patch.6af38ff8812b@nixpkgs.nixlore.dev>
In-Reply-To: <382718@nixpkgs.nixlore.dev>
References: <382718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382718/commits/6af38ff8812bfbff8f94dc3c90c970131dc7e441
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upbound/sources-main.json | 34 +++++++++++------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/up/upbound/sources-main.json b/pkgs/by-name/up/upbound/sources-main.json
index a99993068f14..df929357e1a2 100644
--- a/pkgs/by-name/up/upbound/sources-main.json
+++ b/pkgs/by-name/up/upbound/sources-main.json
@@ -8,38 +8,38 @@
   "fetchurlAttrSet": {
     "docker-credential-up": {
       "aarch64-darwin": {
-        "hash": "sha256-3fx/wjBoFxmeo55QbRw9cl4GFCFehGpZeVAw1bvooSk=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/docker-credential-up/darwin_arm64.tar.gz"
+        "hash": "sha256-TDfRDhOkVZdyp9fGGNtVqZ9EltSIgZv8DHog7OQ+tos=",
+        "url": "https://cli.upbound.io/main/v0.39.0-0.rc.0.12.gfb799fcb/bundle/docker-credential-up/darwin_arm64.tar.gz"
       },
       "aarch64-linux": {
-        "hash": "sha256-FeF7D8WLpK8S6b7QCLaOI7Dm2EzbDqJVp9tfh13BJuU=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/docker-credential-up/linux_arm64.tar.gz"
+        "hash": "sha256-CpLQIagt4dMyWNc/2iy7MXHXnWxHax6eN1wwr/gyw8A=",
+        "url": "https://cli.upbound.io/main/v0.39.0-0.rc.0.12.gfb799fcb/bundle/docker-credential-up/linux_arm64.tar.gz"
       },
       "x86_64-darwin": {
-        "hash": "sha256-00y9wGMwu5ZsTzlNkSvdwEse5eV4xzLiwQjgSTnmW5w=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/docker-credential-up/darwin_amd64.tar.gz"
+        "hash": "sha256-xS+KBa7P7AmaAzT+tMsSpxx5LCJd4Z3pSqGD1olp48c=",
+        "url": "https://cli.upbound.io/main/v0.39.0-0.rc.0.12.gfb799fcb/bundle/docker-credential-up/darwin_amd64.tar.gz"
       },
       "x86_64-linux": {
-        "hash": "sha256-oObO/T/2yOFDaNVJGQCqna130Tyx/sEOCAQMDYhVlNI=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/docker-credential-up/linux_amd64.tar.gz"
+        "hash": "sha256-CRv5Vvxp4N5gy9OHi8FqRW5uBZQ46bDpTF2Fy/3WWxs=",
+        "url": "https://cli.upbound.io/main/v0.39.0-0.rc.0.12.gfb799fcb/bundle/docker-credential-up/linux_amd64.tar.gz"
       }
     },
     "up": {
       "aarch64-darwin": {
-        "hash": "sha256-Bf6O6rsth3D5h5olxqHxULuxxPtNhxP+gN69mJnlQTg=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/up/darwin_arm64.tar.gz"
+        "hash": "sha256-KxDx2c90yJbM/9lgzzYFwczfBnfRQ61klYnSF9Z2/Ag=",
+        "url": "https://cli.upbound.io/main/v0.39.0-0.rc.0.12.gfb799fcb/bundle/up/darwin_arm64.tar.gz"
       },
       "aarch64-linux": {
-        "hash": "sha256-svTHCjw2ZrTEscNpizOmg9leQAbzhWcPfst3nMUhUXg=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/up/linux_arm64.tar.gz"
+        "hash": "sha256-Rr2URDa0sWlkOGkrtfWrHfbxOIzntAaE9OAhPdeZqhQ=",
+        "url": "https://cli.upbound.io/main/v0.39.0-0.rc.0.12.gfb799fcb/bundle/up/linux_arm64.tar.gz"
       },
       "x86_64-darwin": {
-        "hash": "sha256-1LxqRHQjNlRFTGhEyOR9uW407LkqdpVjB3w57hNT/Zk=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/up/darwin_amd64.tar.gz"
+        "hash": "sha256-po7P6qKzSPtrEETtS1k7NFKtVcwI4f3YQ6gD7IfzHQA=",
+        "url": "https://cli.upbound.io/main/v0.39.0-0.rc.0.12.gfb799fcb/bundle/up/darwin_amd64.tar.gz"
       },
       "x86_64-linux": {
-        "hash": "sha256-ZLjhD7uCpBURYozX1IjUTJDzPuKFedIZQhRvMqMMsLY=",
-        "url": "https://cli.upbound.io/main/v0.38.0-0.rc.0.29.g59359e0/bundle/up/linux_amd64.tar.gz"
+        "hash": "sha256-3T0PiocXIBEhis2X4R9hWHgQvdRcrBbAxyGK8imyXUw=",
+        "url": "https://cli.upbound.io/main/v0.39.0-0.rc.0.12.gfb799fcb/bundle/up/linux_amd64.tar.gz"
       }
     }
   },
@@ -49,5 +49,5 @@
     "x86_64-darwin",
     "x86_64-linux"
   ],
-  "version": "0.38.0-0.rc.0.29.g59359e0"
+  "version": "0.39.0-0.rc.0.12.gfb799fcb"
 }
