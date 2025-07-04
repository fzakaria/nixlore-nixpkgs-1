From: "Nikolas Garofil" <nikolas@garofil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Installation manual fix
Date: Fri, 04 Jul 2025 23:46:47 +0000
Message-ID: <422559.patch.855b9f75fb0d@nixpkgs.nixlore.dev>
In-Reply-To: <422559@nixpkgs.nixlore.dev>
References: <422559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422559/commits/855b9f75fb0de4276aef34ead62a8689acc834ef
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix explaining --flake option before mentioning what command it is used for.
Added the optional --flake in the command between square brackets indicating that it's optional.
---
 nixos/doc/manual/installation/installing.chapter.md | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 4ae8bf494848..a1f0261780f7 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -357,14 +357,13 @@ Use the following commands:
     [](#ch-options). A minimal example is shown in
     [Example: NixOS Configuration](#ex-config).
 
-    This command accepts an optional `--flake` option, to also generate a
-    `flake.nix` file, if you want to set up a flake-based configuration.
-
     The command `nixos-generate-config` can generate an initial
-    configuration file for you:
+    configuration file for you. It accepts an optional `--flake` option,
+    to also generate a `flake.nix` file, if you want to set up a flake-based
+    configuration:
 
     ```ShellSession
-    # nixos-generate-config --root /mnt
+    # nixos-generate-config --root /mnt [--flake]
     ```
 
     You should then edit `/mnt/etc/nixos/configuration.nix` to suit your
