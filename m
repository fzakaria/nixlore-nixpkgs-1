From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins: replace generated files with new ones
Date: Sun, 09 Feb 2025 18:17:28 +0000
Message-ID: <380691.patch.79237a798afe@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691/commits/79237a798afef83dd45d512e03dce0f1dc0840bf
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.json        | 41064 ++++++++++++++++
 .../editors/vim/plugins/generated.nix         | 23251 ---------
 .../editors/vim/plugins/vim-plugin-names      |  1787 -
 .../editors/vim/plugins/vim-plugin-names.csv  |  1786 +
 4 files changed, 42850 insertions(+), 25038 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/generated.json
 delete mode 100644 pkgs/applications/editors/vim/plugins/generated.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/vim-plugin-names
 create mode 100644 pkgs/applications/editors/vim/plugins/vim-plugin-names.csv

[nixlore: this patch is 2165139 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vim/plugins/generated.json b/pkgs/applications/editors/vim/plugins/generated.json
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names.csv b/pkgs/applications/editors/vim/plugins/vim-plugin-names.csv

The whole patch: https://github.com/NixOS/nixpkgs/commit/79237a798afef83dd45d512e03dce0f1dc0840bf.patch
