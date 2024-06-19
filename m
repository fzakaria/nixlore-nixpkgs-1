From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.12.6 -> 1.13.1
Date: Wed, 19 Jun 2024 10:20:37 +0000
Message-ID: <320941.c2178318112@nixpkgs.nixlore.dev>
In-Reply-To: <320941@nixpkgs.nixlore.dev>
References: <320941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320941#issuecomment-2178318112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was fast! The changes look good to me. Thanks @GaetanLepage!

The changes do look fine indeed, but unfortunately, the package does not build...
```
Executing npmInstallHook
npm ERR! code 1
npm ERR! path /build/source/packages/pyright
npm ERR! command failed
npm ERR! command sh -c npm run clean && shx cp ../../LICENSE.txt . && npm run build
npm ERR! > basedpyright@1.1.368 clean
npm ERR! > shx rm -rf ./dist ./out LICENSE.txt
npm ERR! 
npm ERR! 
npm ERR! > basedpyright@1.1.368 build
npm ERR! > webpack --mode production --progress
npm ERR! 
npm ERR! PublicPath: (none)
npm ERR! 
npm ERR! WARNING in ../../../../nix/store/bbm28wc5js7sjbv18q4il1zgdcrylssz-pyright-internal-1.13.0/node_modules/vscode-languageserver-textdocument/lib/umd/main.js 14:20-27
npm ERR! Critical dependency: require function is used in a way in which dependencies cannot be statically extracted
npm ERR! 
npm ERR! ERROR in unable to locate '/build/source/docstubs' glob
npm ERR! 
npm ERR! webpack compiled in 20792 ms
npm ERR! <s> [webpack.Progress] 0% 
```
