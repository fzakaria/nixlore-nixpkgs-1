From: "DylanBulfin" <DylanBulfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.smart-open-nvim: init at 2024-06-12
Date: Fri, 23 Aug 2024 11:33:58 +0000
Message-ID: <335477.c2306902765@nixpkgs.nixlore.dev>
In-Reply-To: <335477@nixpkgs.nixlore.dev>
References: <335477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335477#issuecomment-2306902765
X-GitHub-Login: DylanBulfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This plugin relies on `telescope-nvim` and `sqlite-lua` ([link](https://github.com/danielfalk/smart-open.nvim?tab=readme-ov-file#requirements)). Add them please as dependencies, similar to [here](https://github.com/NixOS/nixpkgs/blob/bd4f00ac7fa6b641777b5a7fb08911c456b4ed01/pkgs/applications/editors/vim/plugins/overrides.nix#L197-L199)

Thank you for the help, for some reason I thought the override fields were for build dependencies.
