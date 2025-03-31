From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-tinygit: init at 2025-03-30
Date: Mon, 31 Mar 2025 14:25:17 +0000
Message-ID: <394884.c2766412708@nixpkgs.nixlore.dev>
In-Reply-To: <394884@nixpkgs.nixlore.dev>
References: <394884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394884#issuecomment-2766412708
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage maybe log an issue if none exists ? 

pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh is not recursive. What might work at the expense of creating more derivations during the build is to leverage (neo)vimUtils to create a packpath and use that during the tests.
