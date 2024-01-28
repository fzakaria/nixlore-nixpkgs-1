From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armagetronad: fix desktop icon
Date: Sun, 28 Jan 2024 21:43:52 +0000
Message-ID: <284098.r1847636389@nixpkgs.nixlore.dev>
In-Reply-To: <284098@nixpkgs.nixlore.dev>
References: <284098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284098#pullrequestreview-1847636389
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks armagetronad-dedicated.

```
error: builder for '/nix/store/6h574vqslids9hy7rwf943215vm5n5yi-armagetronad-dedicated-0.2.9.1.1.drv' failed with exit code 1;
       last 10 log lines:
       >  /nix/store/5idwbbv23b6vnqdicx97s3hsgrwwnj7j-coreutils-9.4/bin/mkdir -p '/nix/store/9jsvgahvy7m99rsg06zd9h9jggib9vdm-armagetronad-dedicated-0.2.9.1.1/share/games/armagetronad-dedicated/language'
       >  /nix/store/5idwbbv23b6vnqdicx97s3hsgrwwnj7j-coreutils-9.4/bin/install -c -m 644  language/languages.txt language/english_base.txt language/english_base_notranslate.txt language/american.txt language/british.txt language/deutsch.txt language/french.txt language/spanish.txt language/polish_transliterated.txt language/polish.txt '/nix/store/9jsvgahvy7m99rsg06zd9h9jggib9vdm-armagetronad-dedicated-0.2.9.1.1/share/games/armagetronad-dedicated/language'
       > make  install-data-hook
       > make[3]: Entering directory '/build/source'
       > make[3]: Nothing to be done for 'install-data-hook'.
       > make[3]: Leaving directory '/build/source'
       > make[2]: Leaving directory '/build/source'
       > make[1]: Leaving directory '/build/source'
       > cp: cannot stat '/nix/store/9jsvgahvy7m99rsg06zd9h9jggib9vdm-armagetronad-dedicated-0.2.9.1.1/share/games/armagetronad/desktop/armagetronad.desktop': No such file or directory
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/6h574vqslids9hy7rwf943215vm5n5yi-armagetronad-dedicated-0.2.9.1.1.drv'.
error: 1 dependencies of derivation '/nix/store/mgdc9hi3w7hyj6akb0frkmm7sq8mlw7r-review-shell.drv' failed to build
```
