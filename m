From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.helpview-nvim: init at 2024-08-12
Date: Sun, 18 Aug 2024 08:02:13 +0000
Message-ID: <334208.r2244248540@nixpkgs.nixlore.dev>
In-Reply-To: <334208@nixpkgs.nixlore.dev>
References: <334208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334208#pullrequestreview-2244248540
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin requires the treesitter parser for vimdoc (https://github.com/OXY2DEV/helpview.nvim/?tab=readme-ov-file#installation). I don't know if we should add `nvim-treesitter` to the dependencies.
@teto do you have an opinion ?
