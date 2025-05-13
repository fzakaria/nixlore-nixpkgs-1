From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] added plugins vscode-js-debug as well as nvim-dap-vscode-js
Date: Tue, 13 May 2025 08:29:41 +0000
Message-ID: <406702.r2835779502@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702#pullrequestreview-2835779502
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. When adding `vimPlugins.nvim-dap-vscode-js`, the process must follow the guide for adding new plugins to nixpkgs at https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs.
2. We should not be using node2nix within nixpkgs. Instead, JavaScript packages must be built using `buildNpmPackage` as described in the manual at https://nixos.org/manual/nixpkgs/unstable/#javascript-buildNpmPackage.
