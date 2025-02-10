From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.10.0 -> 9.20.0
Date: Mon, 10 Feb 2025 11:28:10 +0000
Message-ID: <380585.c2647709461@nixpkgs.nixlore.dev>
In-Reply-To: <380585@nixpkgs.nixlore.dev>
References: <380585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380585#issuecomment-2647709461
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a failure for some reason:

```
$ nix build github:onny/nixpkgs/7ff93e884550f48ba6955adc2be8f5c381af651b#eslint
error: builder for '/nix/store/bhpkaxf85nwp64xnhmcayww35jjwks4m-eslint-9.20.0.drv' failed with exit code 1;
       last 25 log lines:
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: wrong ELF type
       > patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
       > patching script interpreter paths in /nix/store/478dgrk6y9qvnysjc18mysldznzihg4w-eslint-9.20.0
       > /nix/store/478dgrk6y9qvnysjc18mysldznzihg4w-eslint-9.20.0/lib/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
       > rm: cannot remove 'lib/node_modules/eslint/node_modules/eslint-config-eslint': No such file or directory
```
