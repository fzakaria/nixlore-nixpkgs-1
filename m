From: "dpomykala" <dpomykala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vimPlugins.avante-nvim_0.0.23_=E2=86=92_lat?= =?utf-8?q?est_revision?=
Date: Fri, 09 May 2025 18:58:44 +0000
Message-ID: <405588.c2867625290@nixpkgs.nixlore.dev>
In-Reply-To: <405588@nixpkgs.nixlore.dev>
References: <405588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405588#issuecomment-2867625290
X-GitHub-Login: dpomykala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is anti-pattern for nix, given that we won't be able to reproduce this accordingly.

It would still be pinned down to a specific revision, just not to a tag. Updating to a newer revision would still require a manual action (PR). So, this can be as reproducible as before, unless I am missing something. [Here](https://github.com/NixOS/nixpkgs/blob/9cc7df71a71b700fd3515bdc7c28dae2b53be860/pkgs/applications/editors/vim/plugins/non-generated/nvim-spectre/default.nix#L10) is a similar example from another Neovim plugin.

> For avante.nvim, I see less and less pros on using it with nix atm, given that the API evolves very fast.

Yes, but I think it would still be useful for people using NixVim to have _relatively_ up-to-date version available by default.
