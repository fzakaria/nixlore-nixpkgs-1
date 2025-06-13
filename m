From: "scraptux" <scraptux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpc: 1.72.0 -> 1.73.0
Date: Fri, 13 Jun 2025 19:33:44 +0000
Message-ID: <415088.c2971438469@nixpkgs.nixlore.dev>
In-Reply-To: <415088@nixpkgs.nixlore.dev>
References: <415088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415088#issuecomment-2971438469
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says [b64f5f4](https://github.com/NixOS/nixpkgs/commit/b64f5f449ac3085e6a1ab37fe9c2cb8c87bee54f) `grpc: 1.73.0 -> 1.73.0` (a bit odd version change) says in `staging` `grpc` fails the checksumming:
> 
> ```
> $ nix build --no-link -f. grpc.src
> error: hash mismatch in fixed-output derivation '/nix/store/0hkmxr6kw3h0hss00p2bbc6isj7bf07h-source.drv':
>          specified: sha256-Lm0GQsz/UjBbXXEE14lT0dcRzVmCKycrlrdBJj+KLu8=
>             got:    sha256-/7xbLCEetpVf4WmS42qChAYnFzoeiCmHagXumW5oIjA=
> error:
> ```

I must have mixed something up unfortunately. I have created a PR fixing this issue.
I verified the new hash manually, it matches the one you provided.
