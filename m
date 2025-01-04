From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.papis-nvim: init at 2024-10-30
Date: Sat, 04 Jan 2025 12:51:30 +0000
Message-ID: <370745.c2571279654@nixpkgs.nixlore.dev>
In-Reply-To: <370745@nixpkgs.nixlore.dev>
References: <370745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370745#issuecomment-2571279654
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an issue for fixing the script?

Not that I am aware of (which means there probably isn't, as I'm the one who added this feature to the vim plugins updater), there is only a todo comment

https://github.com/NixOS/nixpkgs/blob/a8f36e39dcd9ac6f76c9ca5a9856401fd322d464/pkgs/by-name/lu/luarocks-packages-updater/updater.py#L148-L152

But before trying to fix the script, I recently completed a rewrite of pluginupdate.py - https://github.com/PerchunPak/nixpkgs-updaters-library/, so perhaps it is enough to just wait a bit longer until I catch some bugs and implement lua updater using my library.
