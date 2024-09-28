From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] invidious sig helper
Date: Sat, 28 Sep 2024 16:31:38 +0000
Message-ID: <344967.c2380748143@nixpkgs.nixlore.dev>
In-Reply-To: <344967@nixpkgs.nixlore.dev>
References: <344967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344967#issuecomment-2380748143
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested this patch on your system ?

Yes

> the only solution I found was enabling `invidious-sig-helper`, which is currently only available in unstable.

By that I mean "The only thing I tried and it worked".

My VPS is running 24.05, I tested this patch via an equivalent to:

```sh
nixos-rebuild switch \
  --flake .#my-vps \
  --target-host my-vps \
  --override-input nixpkgs github:lelgenio/nixpkgs/backport-invidious-sig-helper
```
