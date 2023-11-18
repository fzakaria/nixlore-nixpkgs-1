From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] singularity-tools.buildImage: remove gawk from buildInputs
Date: Sat, 18 Nov 2023 00:09:11 +0000
Message-ID: <268199.patch.09e831e1737e@nixpkgs.nixlore.dev>
In-Reply-To: <268199@nixpkgs.nixlore.dev>
References: <268199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268199/commits/09e831e1737e7fb64c378e148f0ac4fbedceee36
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 5ff534b49b80..fb2cc78c1db6 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -6,7 +6,6 @@
   writeClosure,
   writeScript,
   e2fsprogs,
-  gawk,
   util-linux,
   bash,
   runtimeShell,
@@ -59,7 +58,6 @@ rec {
               singularity
               e2fsprogs
               util-linux
-              gawk
             ];
             layerClosure = writeClosure contents;
             preVM = vmTools.createEmptyImage {
