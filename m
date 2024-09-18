From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-jjdescription: init at 2024-05-28
Date: Wed, 18 Sep 2024 12:00:51 +0000
Message-ID: <342768.r2312475803@nixpkgs.nixlore.dev>
In-Reply-To: <342768@nixpkgs.nixlore.dev>
References: <342768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342768#pullrequestreview-2312475803
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You'll also need to also update the generated plugins.
I believe you can do this with:

```
nix-shell -p vimPluginsUpdater --run vim-plugins-updater -i pkgs/applications/editors/vim/plugins/vim-plugin-names -o pkgs/applications/editors/vim/plugins/generated.nix
```

(which will auto-commit).
