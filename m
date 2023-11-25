From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-json: init at unstable-2023-09-21
Date: Sat, 25 Nov 2023 00:23:26 +0000
Message-ID: <268982.c1826165167@nixpkgs.nixlore.dev>
In-Reply-To: <268982@nixpkgs.nixlore.dev>
References: <268982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268982#issuecomment-1826165167
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~This require hare build from `master` branch or from this pr #266456 . Maybe i should mark this pr as draft until #266456 is merged.~
> 
> Btw. If hare still said there is no module `encoding::json`, you need to set `third-party` folder to `HAREPATH` env
> 
> ```shell
> export HAREPATH=$HOME/.nix-profile/src/hare/stdlib:$HOME/.nix-profile/src/hare/third-party
> ```

This is already handled by `hare`'s [`setupHook`](https://github.com/NixOS/nixpkgs/blob/67273d0def72ec49e6d4c7225e032a87bbdaaca7/pkgs/development/compilers/hare/setup-hook.sh)
