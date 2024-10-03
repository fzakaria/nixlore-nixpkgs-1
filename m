From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] lib/minver: bump to 2.3.17
Date: Thu, 03 Oct 2024 01:21:39 +0000
Message-ID: <346040.patch.885d66ea4280@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/885d66ea428037dedb8dd0b7629149eacbde277a
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first version that supports zstd compression, to create the option
to eventually switch compression for the binary cache.

It was released one year ago on 2023-11-03 and first shipped in NixOS
23.11.
---
 lib/minver.nix                                    | 2 +-
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/minver.nix b/lib/minver.nix
index 507d45bba4dc..cb9c6ee3156f 100644
--- a/lib/minver.nix
+++ b/lib/minver.nix
@@ -1,2 +1,2 @@
 # Expose the minimum required version for evaluating Nixpkgs
-"2.3"
+"2.3.17"
diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 5cf2a029076e..c2bf1e88ee5a 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -201,6 +201,8 @@
 
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
+- Nixpkgs now requires Nix 2.3.17 or newer to allow for zstd compressed binary artifacts.
+
 - The `sound` options have been removed or renamed, as they had a lot of unintended side effects. See [below](#sec-release-24.11-migration-sound) for details.
 
 - The nvidia driver no longer defaults to the proprietary driver starting with version 560. You will need to manually set `hardware.nvidia.open` to select the proprietary or open driver.
