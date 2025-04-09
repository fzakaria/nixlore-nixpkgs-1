From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Wed, 09 Apr 2025 14:01:39 +0000
Message-ID: <397290.c2789846280@nixpkgs.nixlore.dev>
In-Reply-To: <397290@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#issuecomment-2789846280
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what modifying the build system like that will do, but the build does in fact use maturin.
> 
> ```
> error: derivation '1kz0sb3y7fm8sm0b1kbyad0r2w8gzl4b-python3.12-pydantic-core-2.27.2.drv' may not be deterministic: outputs differ
>          output '/nix/store/7jj8r27i84c2fmkmmpy36dqq3hb2h9r8-python3.12-pydantic-core-2.27.2-dist' differs
>          output '/nix/store/vl8yhs7qr9w4h0hqr4g35q303l7jvczn-python3.12-pydantic-core-2.27.2' differs
> ```
> 
> No visible effect.

Thank you for the feedback @mweinelt, I'll look again into the source and maturin to see what actually causes the ordering differences.
