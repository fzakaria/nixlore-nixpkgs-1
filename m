From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: set ZFS owners
Date: Fri, 21 Mar 2025 13:33:16 +0000
Message-ID: <391866.patch.448e806d8a84@nixpkgs.nixlore.dev>
In-Reply-To: <391866@nixpkgs.nixlore.dev>
References: <391866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391866/commits/448e806d8a84263d645a973d73bca20eb25a2e9e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not being notified for PRs to some of these files, presumably
because maintainers are specified in a non-standard way and we have
multiple versions.

See e.g.
https://github.com/NixOS/nixpkgs/pull/389010#issuecomment-2715134629

(cherry picked from commit 46a13b407fe3cba41b1f074749d903e02d595683)
(cherry picked from commit a9292d1c33868695a6b59b8193c91cfe9695e755)
---
 ci/OWNERS | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 039ab34af278..5dbe009276a1 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -377,10 +377,10 @@ pkgs/by-name/fo/forgejo/                @adamcstephens @bendlas @emilylange
 /pkgs/development/ocaml-modules     @ulrikstrid
 
 # ZFS
-pkgs/os-specific/linux/zfs/2_1.nix        @raitobezarius
-pkgs/os-specific/linux/zfs/generic.nix    @raitobezarius
-nixos/modules/tasks/filesystems/zfs.nix   @raitobezarius
-nixos/tests/zfs.nix                       @raitobezarius
+/nixos/modules/tasks/filesystems/zfs.nix  @adamcstephens @amarshall
+/nixos/tests/zfs.nix                      @adamcstephens @amarshall
+/pkgs/os-specific/linux/zfs               @adamcstephens @amarshall
+/pkgs/os-specific/linux/zfs/2_1.nix       @raitobezarius
 
 # Zig
 /pkgs/development/compilers/zig @figsoda
