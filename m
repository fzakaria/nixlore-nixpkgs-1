From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Mon, 21 Oct 2024 06:53:46 +0000
Message-ID: <345954.c2425759437@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2425759437
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GaetanLepage, Do you know what happened to all the marked-broken packages on aarch64-darwin? If this change caused it, it would be a blocker, as we cannot make CERN ROOT unavailable just to update XRootD.
> 
> ```
> error: Package ‘isa-l-2.31.0’ in /home/gaetan/nixpkgs/pkgs/development/libraries/isa-l/default.nix:21 is marked as broken, refusing to evaluate.
> ```

How about not injecting `isa-l` to `buildInputs` on `aarch64-darwin`?
