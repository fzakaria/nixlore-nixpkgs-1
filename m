From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] Adapt GitHub workflows for updated image build results.
Date: Mon, 05 Aug 2024 04:06:54 +0000
Message-ID: <332392.patch.60222ec1b394@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/60222ec1b394d0a5cc8eabb57718a5fd7ff12624
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/xnodeos-build-netboot.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/xnodeos-build-netboot.yml b/.github/workflows/xnodeos-build-netboot.yml
index d10440cbca22..8feb9c8f3673 100644
--- a/.github/workflows/xnodeos-build-netboot.yml
+++ b/.github/workflows/xnodeos-build-netboot.yml
@@ -8,7 +8,7 @@ on:
 
 jobs:
   build:
-    name: Build XnodeOS ISO Image
+    name: Build XnodeOS Netboot/iPXE Image and Support Files
     runs-on: ubuntu-22.04
     steps:
       - name: Git checkout
