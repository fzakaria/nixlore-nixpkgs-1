From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove executable bit from .nix files
Date: Sat, 14 Sep 2024 08:24:27 +0000
Message-ID: <341771.patch.95e1500ffd76@nixpkgs.nixlore.dev>
In-Reply-To: <341771@nixpkgs.nixlore.dev>
References: <341771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341771/commits/95e1500ffd762da5570f7e749ec1e90af8cb8e35
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

???
---
 maintainers/scripts/update.nix                     | 0
 pkgs/by-name/de/densify/package.nix                | 0
 pkgs/by-name/hd/hdrop/package.nix                  | 0
 pkgs/by-name/my/mybbscan/package.nix               | 0
 pkgs/by-name/nr/nrf-command-line-tools/package.nix | 0
 pkgs/by-name/op/openscap/package.nix               | 0
 pkgs/by-name/un/unhide-gui/package.nix             | 0
 pkgs/by-name/un/unhide/package.nix                 | 0
 pkgs/by-name/uu/uuu/package.nix                    | 0
 9 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 maintainers/scripts/update.nix
 mode change 100755 => 100644 pkgs/by-name/de/densify/package.nix
 mode change 100755 => 100644 pkgs/by-name/hd/hdrop/package.nix
 mode change 100755 => 100644 pkgs/by-name/my/mybbscan/package.nix
 mode change 100755 => 100644 pkgs/by-name/nr/nrf-command-line-tools/package.nix
 mode change 100755 => 100644 pkgs/by-name/op/openscap/package.nix
 mode change 100755 => 100644 pkgs/by-name/un/unhide-gui/package.nix
 mode change 100755 => 100644 pkgs/by-name/un/unhide/package.nix
 mode change 100755 => 100644 pkgs/by-name/uu/uuu/package.nix

diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/de/densify/package.nix b/pkgs/by-name/de/densify/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/my/mybbscan/package.nix b/pkgs/by-name/my/mybbscan/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/nr/nrf-command-line-tools/package.nix b/pkgs/by-name/nr/nrf-command-line-tools/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/un/unhide-gui/package.nix b/pkgs/by-name/un/unhide-gui/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/un/unhide/package.nix b/pkgs/by-name/un/unhide/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/uu/uuu/package.nix b/pkgs/by-name/uu/uuu/package.nix
old mode 100755
new mode 100644
