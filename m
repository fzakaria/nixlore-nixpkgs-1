From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/profiles/base: install vim w/nix-syntax plugin"
Date: Tue, 24 Sep 2024 20:30:51 +0000
Message-ID: <343800.r2326401872@nixpkgs.nixlore.dev>
In-Reply-To: <343800@nixpkgs.nixlore.dev>
References: <343800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343800#pullrequestreview-2326401872
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I must say, I'm not too happy about the situation: the addition was not coordinated with the vim-nix maintainers (not with me at least), so I won't bother submitting fixes against vim/vim. Also this cost me a few hours of debugging trying to find out why manual changes in vim-nix didn't have any effect in my test setup :upside_down_face: 

Anyways, the sole purpose of my old patch was to have *some* Nix highlighting in the installer. The same seems to be fulfilled now with Vim 9, so it's fine by me.

> Also vimPlugins.vim-nix is unmaintained now

Oh, we do have actual maintainers for `vimPluginx.X`? I thought that's merely just generated and somebody(tm) takes care of this. But sure, will add myself :) 
EDIT: huh, seems all plugins only have `meta.homepage`?

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
