From: "pierrot-lc" <pierrot-lc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing lua dependency of the LuaSnip nvim plugin
Date: Mon, 02 Sep 2024 06:01:57 +0000
Message-ID: <306367.c2323878756@nixpkgs.nixlore.dev>
In-Reply-To: <306367@nixpkgs.nixlore.dev>
References: <306367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306367#issuecomment-2323878756
X-GitHub-Login: pierrot-lc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, just a quick comment to say that now LuaSnip is shipped with jsregexp (thanks!). If I understand correctly, it works for this plugin because it is declared as a luarocks lib and is wrapped around [it](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/lua-modules/generated-packages.nix#L2157).

Do you think we should do the same thing for other common vim plugins (such as Neorg, which has a lot of dependencies as well)? I saw the development of [rocks.nvim](https://github.com/nvim-neorocks/rocks.nvim) and I wonder if we should automatically detect the dependencies declared by plugins that way?
