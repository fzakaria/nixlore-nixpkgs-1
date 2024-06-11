From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.2.0 -> 18.3.0
Date: Tue, 11 Jun 2024 19:15:56 +0000
Message-ID: <319039.c2161445354@nixpkgs.nixlore.dev>
In-Reply-To: <319039@nixpkgs.nixlore.dev>
References: <319039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319039#issuecomment-2161445354
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 319039` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package failed to build:
> 
> Strange, on `b79dc36` I get:
> 
> ```
> 0x4A6F@darwin01 ~/nixpkgs (git)-[master-atuin] % nix-build -A pkgs.atuin
> /nix/store/yd43rcpgx11nd6aqs81ykzm83xa4phk8-atuin-18.3.0
> ```

Yeah, I think my remote builder on Darwin might be misconfigured. Gimme a sec
