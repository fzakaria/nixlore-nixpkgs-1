From: "starzation" <starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-json: init at unstable-2023-09-21
Date: Tue, 21 Nov 2023 15:25:07 +0000
Message-ID: <268982.c1821140438@nixpkgs.nixlore.dev>
In-Reply-To: <268982@nixpkgs.nixlore.dev>
References: <268982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268982#issuecomment-1821140438
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This require hare build from `master` branch or from this pr #266456 .
Maybe i should mark this pr as draft until #266456 is merged.~

Btw. If hare still said there is no module `encoding::json`, you need to set `third-party` folder to `HAREPATH` env
```sh
export HAREPATH=$HOME/.nix-profile/src/hare/stdlib:$HOME/.nix-profile/src/hare/third-party
```
