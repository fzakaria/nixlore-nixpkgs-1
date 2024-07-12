From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 19:59:46 +0000
Message-ID: <326406.c2226275454@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2226275454
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 326406` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> > 172 packages marked as broken and skipped:
> > 1 package failed to build:
> > 22 packages built:
> 
> rerun, the failed build, is broken on master
> 
> ```shell
> $ hydra-check rerun --arch aarch64-darwin --short --channel master
> Build Status for rerun.aarch64-darwin on master
> ✖ (Failed) rerun-0.13.0 from 2024-07-07 - https://hydra.nixos.org/build/265352979
> ```

Sounds good, thanks for double checking (and thanks for a new cli tool i need to use more often)
