From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.programs.neovim: add vimdiffAlias option
Date: Sun, 26 Nov 2023 19:43:47 +0000
Message-ID: <266117.c1826878875@nixpkgs.nixlore.dev>
In-Reply-To: <266117@nixpkgs.nixlore.dev>
References: <266117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266117#issuecomment-1826878875
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought the viAlias and vimAlias was to keep the compatibility when migrating to NeoViM, if so it lacks a proper vimdiff link to be complete (which can be used to configure git).

I disagree with the viAlias and vimAlias settings, nvim != vi or vim. They predate my maintainership and are kept for backwards compatibility. 

Can't you use `nvimdiff` that is supported by any recent git (just run `git difftool --tool-help`). 

Any code has a maintainance cost.
