From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: add ddc.vim and related plugins
Date: Thu, 22 Aug 2024 16:23:07 +0000
Message-ID: <293289.c2305167588@nixpkgs.nixlore.dev>
In-Reply-To: <293289@nixpkgs.nixlore.dev>
References: <293289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293289#issuecomment-2305167588
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified the rebased-and-updated plugins in this PR still work with my vim setup!

Other than needing to still add the `pum` dependency (per comment thread above), I'm happy with this.

For anyone curious, my setup/use of these is [over here](https://github.com/euank/neodotfiles/blob/cec4eef9cc9075e6dc54e58ff9ffda52656c4c2d/shared/vim/vim.nix#L58-L126), with these two PRs pulled in via [an overlay](https://github.com/euank/neodotfiles/blob/cec4eef9cc9075e6dc54e58ff9ffda52656c4c2d/flake.nix#L44-L56).
