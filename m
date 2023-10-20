From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove execute bit for non-executable `*.nix` files
Date: Fri, 20 Oct 2023 18:08:36 +0000
Message-ID: <262351.patch.e6321d278825@nixpkgs.nixlore.dev>
In-Reply-To: <262351@nixpkgs.nixlore.dev>
References: <262351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262351/commits/e6321d2788254242956443c624a026cba9f9f3d6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/confd.nix                            | 0
 pkgs/applications/audio/soundwireserver/default.nix              | 0
 pkgs/applications/editors/neovim/neovim-gtk.nix                  | 0
 pkgs/applications/graphics/structorizer/default.nix              | 0
 pkgs/applications/misc/fluxboxlauncher/default.nix               | 0
 pkgs/applications/science/biology/poretools/default.nix          | 0
 pkgs/applications/science/biology/trimal/default.nix             | 0
 pkgs/applications/science/biology/vcftools/default.nix           | 0
 pkgs/applications/virtualization/vmware-workstation/default.nix  | 0
 pkgs/data/fonts/vazir-fonts/default.nix                          | 0
 pkgs/development/python-modules/atlassian-python-api/default.nix | 0
 pkgs/development/python-modules/osmnx/default.nix                | 0
 pkgs/development/python-modules/streamlit/default.nix            | 0
 pkgs/development/python-modules/zstandard/default.nix            | 0
 pkgs/misc/uq/default.nix                                         | 0
 pkgs/servers/unifi-video/default.nix                             | 0
 pkgs/tools/archivers/payload-dumper-go/default.nix               | 0
 pkgs/tools/misc/starfetch/default.nix                            | 0
 pkgs/tools/misc/szyszka/default.nix                              | 0
 pkgs/tools/networking/ipfetch/default.nix                        | 0
 20 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 nixos/modules/services/misc/confd.nix
 mode change 100755 => 100644 pkgs/applications/audio/soundwireserver/default.nix
 mode change 100755 => 100644 pkgs/applications/editors/neovim/neovim-gtk.nix
 mode change 100755 => 100644 pkgs/applications/graphics/structorizer/default.nix
 mode change 100755 => 100644 pkgs/applications/misc/fluxboxlauncher/default.nix
 mode change 100755 => 100644 pkgs/applications/science/biology/poretools/default.nix
 mode change 100755 => 100644 pkgs/applications/science/biology/trimal/default.nix
 mode change 100755 => 100644 pkgs/applications/science/biology/vcftools/default.nix
 mode change 100755 => 100644 pkgs/applications/virtualization/vmware-workstation/default.nix
 mode change 100755 => 100644 pkgs/data/fonts/vazir-fonts/default.nix
 mode change 100755 => 100644 pkgs/development/python-modules/atlassian-python-api/default.nix
 mode change 100755 => 100644 pkgs/development/python-modules/osmnx/default.nix
 mode change 100755 => 100644 pkgs/development/python-modules/streamlit/default.nix
 mode change 100755 => 100644 pkgs/development/python-modules/zstandard/default.nix
 mode change 100755 => 100644 pkgs/misc/uq/default.nix
 mode change 100755 => 100644 pkgs/servers/unifi-video/default.nix
 mode change 100755 => 100644 pkgs/tools/archivers/payload-dumper-go/default.nix
 mode change 100755 => 100644 pkgs/tools/misc/starfetch/default.nix
 mode change 100755 => 100644 pkgs/tools/misc/szyszka/default.nix
 mode change 100755 => 100644 pkgs/tools/networking/ipfetch/default.nix

diff --git a/nixos/modules/services/misc/confd.nix b/nixos/modules/services/misc/confd.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/audio/soundwireserver/default.nix b/pkgs/applications/audio/soundwireserver/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/misc/fluxboxlauncher/default.nix b/pkgs/applications/misc/fluxboxlauncher/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/science/biology/poretools/default.nix b/pkgs/applications/science/biology/poretools/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/science/biology/trimal/default.nix b/pkgs/applications/science/biology/trimal/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/science/biology/vcftools/default.nix b/pkgs/applications/science/biology/vcftools/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/data/fonts/vazir-fonts/default.nix b/pkgs/data/fonts/vazir-fonts/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/development/python-modules/atlassian-python-api/default.nix b/pkgs/development/python-modules/atlassian-python-api/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/development/python-modules/osmnx/default.nix b/pkgs/development/python-modules/osmnx/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/misc/uq/default.nix b/pkgs/misc/uq/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/servers/unifi-video/default.nix b/pkgs/servers/unifi-video/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/tools/archivers/payload-dumper-go/default.nix b/pkgs/tools/archivers/payload-dumper-go/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/tools/misc/starfetch/default.nix b/pkgs/tools/misc/starfetch/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/tools/misc/szyszka/default.nix b/pkgs/tools/misc/szyszka/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/tools/networking/ipfetch/default.nix b/pkgs/tools/networking/ipfetch/default.nix
old mode 100755
new mode 100644
