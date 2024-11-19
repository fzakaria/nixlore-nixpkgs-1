From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add vimPlugins.{nvzone-menu,nvzone-minty,nvzone-volt}
Date: Tue, 19 Nov 2024 10:37:14 +0000
Message-ID: <357120.c2485320989@nixpkgs.nixlore.dev>
In-Reply-To: <357120@nixpkgs.nixlore.dev>
References: <357120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357120#issuecomment-2485320989
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugins are indeed don't depend on nvchad, but they have so generic names, that I would keep nvchad prefix

BTW, you forgot to specify dependencies. Could you please do it, similar to [here](https://github.com/NixOS/nixpkgs/blob/bd4f00ac7fa6b641777b5a7fb08911c456b4ed01/pkgs/applications/editors/vim/plugins/overrides.nix#L197-L199)?
