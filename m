From: "Relief Melone" <relief.melone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] added plugins vscode-js-debug as well as nvim-dap-vscode-js
Date: Tue, 13 May 2025 08:21:21 +0000
Message-ID: <406702.patch.ca4397497f76@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702/commits/ca4397497f76ac8302f2d088b6c4172463852cd5
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nvim-dap-vscode-js/default.nix            |    21 +
 .../non-generated/vscode-js-debug/default.nix |    49 +
 .../vscode-js-debug/dependencies/default.nix  |    15 +
 .../vscode-js-debug/dependencies/node-env.nix |   699 +
 .../dependencies/node-packages.nix            | 11210 ++++++++++++++++
 .../vscode-js-debug/dependencies/package.json |   163 +
 6 files changed, 12157 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/nvim-dap-vscode-js/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/default.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/node-env.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/node-packages.nix
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/package.json

[nixlore: this patch is 473460 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dap-vscode-js/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dap-vscode-js/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/node-env.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/node-env.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/node-packages.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/node-packages.nix
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/package.json b/pkgs/applications/editors/vim/plugins/non-generated/vscode-js-debug/dependencies/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/ca4397497f76ac8302f2d088b6c4172463852cd5.patch
