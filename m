From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages, vimPlugins: update on 2024-11-13
Date: Thu, 14 Nov 2024 14:06:56 +0000
Message-ID: <355724.c2476443958@nixpkgs.nixlore.dev>
In-Reply-To: <355724@nixpkgs.nixlore.dev>
References: <355724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355724#issuecomment-2476443958
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Starting after this update, sorting should not change. Could someone check that running update script again would not affect sorting please?
> 
> EDIT: you didn't run `nixpkgs-updater` from master, but it's fine

Nah, I use it from my pinned nixpkgs on nixos-unstable
```nix
          vim-update = ''nix run nixpkgs#vimPluginsUpdater -- --github-token=$(echo $GITHUB_TOKEN)'';
```
