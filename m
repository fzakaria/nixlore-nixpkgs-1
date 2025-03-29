From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Sat, 29 Mar 2025 15:53:48 +0000
Message-ID: <393108.c2763576332@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2763576332
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: build of '/nix/store/q6hvl35acfkkyv9krgg49i3ih1zpy5mc-immich-geodata.drv' on 'ssh-ng://bob-the-builder@eclipse.sefa.cloud' failed: hash mismatch in fixed-output derivation '/nix/store/q6hvl35acfkkyv9krgg49i3ih1zpy5mc-immich-geodata.drv':
>          specified: sha256-u6m6gSFBMtVmknS/adj1R8GcU8IHtebdDWBkrVeIXio=
>             got:    sha256-bg+KON+ydWlRJ8MsIL7Ue0c97aqiiItuK8+kFngd6W0=
> error: builder for '/nix/store/q6hvl35acfkkyv9krgg49i3ih1zpy5mc-immich-geodata.drv' failed with exit code 1
> ```
> 
> I'd hope that Archive.org is reproducible :/

it's not, this happens all the time, usually takes a few days to a week for the sha to stabilize in my upgrade experience for immich I haven't looked into why it keeps changing (guessing we just keep getting latest until it eventually ends up in an archive?)
