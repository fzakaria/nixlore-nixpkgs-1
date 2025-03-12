From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: update boto and fsspec ecosystem
Date: Wed, 12 Mar 2025 16:22:54 +0000
Message-ID: <382202.c2718438029@nixpkgs.nixlore.dev>
In-Reply-To: <382202@nixpkgs.nixlore.dev>
References: <382202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382202#issuecomment-2718438029
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed on Hydra that gcsfs source won't fetch:
> 
> ```
> $ nix build -f. python3.pkgs.gcsfs.src
> error: hash mismatch in fixed-output derivation '/nix/store/rmcz6gdd49vpzwk7l8g4nffwpv7kp2lv-source.drv':
>          specified: sha256-1nPhttEmGI8jreMe5hwOZRALJa5QTNOw2McisV+cR54=
>             got:    sha256-CXv0SbwOaEjD5HkJgPRfGk+VfciDjpvwomM5oCi6VIw=
> ```
> 
> I'm not sure if they've moved the tag or what's happened.

See https://github.com/NixOS/nixpkgs/pull/389275
