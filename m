From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cmp-dotenv: init at 2024-04-23
Date: Fri, 23 Aug 2024 06:46:15 +0000
Message-ID: <307352.c2306404454@nixpkgs.nixlore.dev>
In-Reply-To: <307352@nixpkgs.nixlore.dev>
References: <307352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307352#issuecomment-2306404454
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SergioRibera,

This plugin relies on `nvim-cmp`. Would it be possible to add them as dependencies, similar to [here](https://github.com/NixOS/nixpkgs/blob/bd4f00ac7fa6b641777b5a7fb08911c456b4ed01/pkgs/applications/editors/vim/plugins/overrides.nix#L197-L199)?
