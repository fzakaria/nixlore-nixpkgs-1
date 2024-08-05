From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] singularity-tools.buildImage: remove gawk from nativeBuildInputs
Date: Mon, 05 Aug 2024 09:13:51 +0000
Message-ID: <332437.patch.41061c6754bd@nixpkgs.nixlore.dev>
In-Reply-To: <332437@nixpkgs.nixlore.dev>
References: <332437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332437/commits/41061c6754bdee30d7dd5f29778f8ed4e20424fe
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 0e852bdf6ee6..665ac75ab851 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -8,7 +8,6 @@
   writeScript,
   # Native build inputs
   e2fsprogs,
-  gawk,
   util-linux,
   # Build inputs
   bash,
@@ -63,7 +62,6 @@ rec {
               singularity
               e2fsprogs
               util-linux
-              gawk
             ];
             strictDeps = true;
             layerClosure = writeClosure contents;
