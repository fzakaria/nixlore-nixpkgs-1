From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 19:58:50 +0000
Message-ID: <326406.c2226272314@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2226272314
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 326406` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 172 packages marked as broken and skipped:
> 1 package failed to build:
> 22 packages built:

rerun, the failed build, is broken on master
```console
$ hydra-check rerun --arch aarch64-darwin --short --channel master
Build Status for rerun.aarch64-darwin on master
✖ (Failed) rerun-0.13.0 from 2024-07-07 - https://hydra.nixos.org/build/265352979
```
