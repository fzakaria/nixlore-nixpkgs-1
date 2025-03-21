From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: add owners for ZFS NixOS module
Date: Fri, 21 Mar 2025 13:21:19 +0000
Message-ID: <391863.patch.d1f47e4cf3e9@nixpkgs.nixlore.dev>
In-Reply-To: <391863@nixpkgs.nixlore.dev>
References: <391863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391863/commits/d1f47e4cf3e9323678c252db62592881dc955872
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing change from 46a13b407fe3cba41b1f074749d903e02d595683.
---
 ci/OWNERS | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 95ce60428ebe..4c9fe35f738a 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -403,8 +403,9 @@ pkgs/by-name/fo/forgejo/                @adamcstephens @bendlas @emilylange
 /pkgs/development/ocaml-modules     @ulrikstrid
 
 # ZFS
-/nixos/tests/zfs.nix        @adamcstephens @amarshall
-/pkgs/os-specific/linux/zfs @adamcstephens @amarshall
+/nixos/modules/tasks/filesystems/zfs.nix @adamcstephens @amarshall
+/nixos/tests/zfs.nix                     @adamcstephens @amarshall
+/pkgs/os-specific/linux/zfs              @adamcstephens @amarshall
 
 # Zig
 /pkgs/development/compilers/zig @figsoda @RossComputerGuy
