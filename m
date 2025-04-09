From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: add systemd-run to switch-to-configuration
Date: Wed, 09 Apr 2025 11:32:44 +0000
Message-ID: <380918.c2789377758@nixpkgs.nixlore.dev>
In-Reply-To: <380918@nixpkgs.nixlore.dev>
References: <380918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380918#issuecomment-2789377758
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems that some tests are failing though:
> 
> ```
>        > nix-repl> Test flake based NixOS configuration
>        > spawn sh -c nixos-rebuild repl --no-reexec --flake path:$HOME#testconf
>        > Expecting: nix-repl>
>        > warning: you don't have Internet access; disabling some network-dependent features
>        > Nix 2.24.14
>        > Type :? for help.
>        > copying '/build/test-tmp/store/05pkfq4br2wgxpr441qirj9klwchqdw5-source/' to the store
>        > Timeout waiting for: nix-repl>
>        >
>        For full logs, run 'nix log /nix/store/3y85w8wzv7bx6vrw8bm2b123ykdcmlv0-test-nixos-rebuild-repl.drv'.
> ```

Seems unrelated, those `nix-repl` tests are kind flaky. Will take a look later, but unlikely to be caused by this PR.
