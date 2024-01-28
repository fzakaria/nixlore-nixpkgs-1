From: "o-az" <o-az@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biome: 1.4.1 -> 1.5.3
Date: Sun, 28 Jan 2024 04:47:56 +0000
Message-ID: <283962.c1913450260@nixpkgs.nixlore.dev>
In-Reply-To: <283962@nixpkgs.nixlore.dev>
References: <283962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283962#issuecomment-1913450260
X-GitHub-Login: o-az
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The source has a hash mismatch:
> 
> ```
> unpacking source archive /build/v1.5.3.tar.gz
> error: hash mismatch in fixed-output derivation '/nix/store/54pn6a636mgyvgdd62n6dyywlafi6cfr-source.drv':
>          specified: sha256-0xLpZIqBaM4hTWsJzkVZMuDySFSXCLpQm/maCaXDJQo=
>             got:    sha256-70LHsmS01ssD4yCbHfBouV+NyhMIlBbX0jcHFu8aLMw=
> ```
> 
> And also need to update the cargo hash to `sha256-wf6X6aY1O9EABQ6sDNAb3XsVrC0lgUtpgoieiPZ7r3k=`.

thank you. Updated!
