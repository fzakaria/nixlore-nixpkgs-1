From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.24.2 -> 0.25.0
Date: Thu, 13 Feb 2025 16:13:13 +0000
Message-ID: <380372.r2615560253@nixpkgs.nixlore.dev>
In-Reply-To: <380372@nixpkgs.nixlore.dev>
References: <380372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380372#pullrequestreview-2615560253
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380372`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- esbuild
- libsForQt5.bismuth (plasma5Packages.bismuth)
- opcua-commander
- plausible
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- vscode-extensions.rust-lang.rust-analyzer

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- opcua-commander

  :white_check_mark: 5 packages built:

- esbuild
- plausible
- quarto
- quartoMinimal
- vscode-extensions.rust-lang.rust-analyzer

Extracted from opcua-commander-x86_64-darwin.log
```
Executing npmBuildHook

> opcua-commander@0.39.0 build
> tsc -b && npm run bundle


> opcua-commander@0.39.0 bundle
> esbuild --bundle --outfile=bin/bundle.js --external:blessed  --external:chalk --external:wrap-ansi --minify-syntax --s
ourcemap --platform=node lib/index.ts

✘ [0m41;31m[[0m41;97mERROR[0m41;31m] No loader is configured for ".node" files: node_modules/fsevents/fsevents.node

    node_modules/fsevents/fsevents.js:13:23:
      13 │ const Native = require("./fsevents.node");
         ╵                        ~~~~~~~~~~~~~~~~~

1 error

ERROR: `npm build` failed
```
Same error was reported in https://github.com/NixOS/nixpkgs/pull/298088#issuecomment-2015972979

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- opcua-commander

  :white_check_mark: 5 packages built:

- esbuild
- plausible
- quarto
- quartoMinimal
- vscode-extensions.rust-lang.rust-analyzer
