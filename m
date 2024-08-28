From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Pureref
Date: Wed, 28 Aug 2024 19:34:50 +0000
Message-ID: <335376.c2316108356@nixpkgs.nixlore.dev>
In-Reply-To: <335376@nixpkgs.nixlore.dev>
References: <335376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335376#issuecomment-2316108356
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I am the maintainer of pureref) Jumping on this issue, but even with 1.11.1 the pureref package is now broken. It seems like the pureref team has silently changed the binary for the old version.

```
error: hash mismatch in fixed-output derivation '/nix/store/i7qx0faca3fnznkxh0mq9rd8b372zx3c-PureRef-1.11.1_x64.Appimage.drv':
         specified: sha256-da/dH0ruI562JylpvE9f2zMUSJ56+T7Y0xlP/xr3yhY=
            got:    sha256-47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=
```

I'll try and put together a PR to bump pureref to the latest 2.0.2 today.

@wramzo In future please ping maintainers when opening an issue as mentioned in the issue template, thanks!
