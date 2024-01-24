From: "Daniel Sidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 24 Jan 2024 04:56:04 +0000
Message-ID: <283392.patch.d4477ac2f171@nixpkgs.nixlore.dev>
In-Reply-To: <283392@nixpkgs.nixlore.dev>
References: <283392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283392/commits/d4477ac2f171ab5946f1f51bebd9e5e8705db19d
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 doc/build-helpers/images/dockertools.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index f0192516b031..9ab0eb8a8a70 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -817,7 +817,7 @@ Because of this, using this function requires the `kvm` device to be available,
 
 `diskSize` (Number; _optional_)
 
-: Controls the disk size (in megabytes) of the VM used to merge the layers of `fromImage`.
+: Controls the disk size (in megabytes) of the VM used to unpack the image.
 
   _Default value:_ 1024.
 
@@ -964,7 +964,6 @@ dockerTools.exportImage {
 
 Building this will give us the expected output:
 
-(you can't build this unless you also have an image named `image.tar.gz` in the same directory as your package!)
 ```shell
 $ nix-build
 (output removed for clarity)
