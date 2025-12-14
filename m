From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_nvim-treesitter_`master`_branch_=E2=86=92_`?= =?utf-8?q?main=3F`_branch?=
Date: Sun, 14 Dec 2025 20:59:10 +0000
Message-ID: <415438.c3652126173@nixpkgs.nixlore.dev>
In-Reply-To: <415438@nixpkgs.nixlore.dev>
References: <415438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415438#issuecomment-3652126173
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvim-treesitter have now switched and made `main` their default branch.

According to their [support policy](https://github.com/nvim-treesitter/nvim-treesitter/?tab=readme-ov-file#requirements):

> The support policy for Neovim is
>
> 1.  the latest stable release;
> 2.  the latest nightly prerelease. > Other versions may work but are neither tested nor considered for fixes. In general, compatibility with Nvim 0.X is removed after the release of Nvim 0.(X+1).1.

They haven't published a 1.0 release (and I don't think they will for a long time), but I would say now is the time for us to make the switch in nixpkgs.
