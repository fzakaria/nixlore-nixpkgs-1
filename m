From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teal-language-server: dev-1 -> 0.0.5.1
Date: Thu, 21 Nov 2024 22:53:22 +0000
Message-ID: <356677.c2492519424@nixpkgs.nixlore.dev>
In-Reply-To: <356677@nixpkgs.nixlore.dev>
References: <356677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356677#issuecomment-2492519424
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to squash and merge but it seems to break other packages. Could you fix those please ? it probably means updating them as well
```
6 packages failed to build:
lua51Packages.cyan luaPackages.cyan lua53Packages.cyan lua54Packages.cyan luajitPackages.cyan vimPlugins.nvim-teal-maker

15 packages built:
lua51Packages.lusc_luv lua51Packages.teal-language-server lua51Packages.tl luaPackages.lusc_luv luaPackages.teal-language-server luaPackages.tl lua53Packages.lusc_luv lua53Packages.teal-language-server lua53Packages.tl lua54Packages.lusc_luv lua54Packages.teal-language-server lua54Packages.tl luajitPackages.lusc_luv luajitPackages.teal-language-server luajitPackages.tl
```
