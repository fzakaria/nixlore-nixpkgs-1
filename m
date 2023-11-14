From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: 1.11.47 -> 1.11.50
Date: Tue, 14 Nov 2023 13:40:12 +0000
Message-ID: <266296.c1810224315@nixpkgs.nixlore.dev>
In-Reply-To: <266296@nixpkgs.nixlore.dev>
References: <266296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266296#issuecomment-1810224315
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
element-web> yarn run v1.22.19
element-web> warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
element-web> $ webpack --progress --mode production --offline
element-web> [webpack-cli] Error: Unknown option '--offline'
element-web> [webpack-cli] Run 'webpack --help' to see available commands and options
element-web> error Command failed with exit code 2.
element-web> info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error: builder for '/nix/store/pw5hq73rwaprp44g6v13y1g6cxpzd1nl-element-web-1.11.49.drv' failed with exit code 2;
       last 10 log lines:
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ tsc --project ./tsconfig.module_system.json && node ./lib/module_system/scripts/install.js --offline
Done in 3.21s.
yarn run v1.22.19
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ webpack --progress --mode production --offline
       > [webpack-cli] Error: Unknown option '--offline'
       > [webpack-cli] Run 'webpack --help' to see available commands and options
error Command failed with exit code 2.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run 'nix log /nix/store/pw5hq73rwaprp44g6v13y1g6cxpzd1nl-element-web-1.11.49.drv'.
```

any ideas? :confused:
