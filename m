From: "ptdewey" <ptdewey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.darkearth-nvim: init at 2024-07-19
Date: Fri, 23 Aug 2024 20:10:58 +0000
Message-ID: <336614.c2307745368@nixpkgs.nixlore.dev>
In-Reply-To: <336614@nixpkgs.nixlore.dev>
References: <336614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336614#issuecomment-2307745368
X-GitHub-Login: ptdewey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the updater `nix-shell -p vimPluginsUpdater --run vim-plugins-updater`, I am now also getting a 404 error resulting from the `andsild/peskcolor.vim` plugin, which appears to no longer exist on GitHub. 
```
HTTP Error 404: Not Found, Retrying in 3 seconds...
HTTP Error 404: Not Found, Retrying in 6 seconds...
HTTP Error 404: Not Found, Retrying in 12 seconds...
1475 plugins were checked, 1 plugin(s) could not be downloaded:

PluginDesc(repo=Repo(peskcolor.vim, https://github.com/andsild/peskcolor.vim/), branch='', alias=''): HTTP Error 404: Not Found
```

I'm going to open an issue about this error since the package may need to be removed. (#336856)

I will rebase into a single commit and add the `generated.nix` file once this issue is resolved.
