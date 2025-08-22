From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_nvim-treesitter_`master`_branch_=E2=86=92_`?= =?utf-8?q?main=3F`_branch?=
Date: Fri, 22 Aug 2025 13:28:30 +0000
Message-ID: <415438.c3214388033@nixpkgs.nixlore.dev>
In-Reply-To: <415438@nixpkgs.nixlore.dev>
References: <415438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415438#issuecomment-3214388033
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nvim-treesitter/nvim-treesitter/pull/7895#issuecomment-2912063829

We should hold off on migrating in nixpkgs until nvim-treesitter has an official release. And when that happens, we should probably pin the release tags. 

Perhaps we could create a nix-community nvim-treesitter-main overlay for users who want to use the main branch in the meantime...
