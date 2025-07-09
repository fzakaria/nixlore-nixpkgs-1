From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libirecovery: fix udevrule
Date: Wed, 09 Jul 2025 19:12:20 +0000
Message-ID: <419291.c3053727385@nixpkgs.nixlore.dev>
In-Reply-To: <419291@nixpkgs.nixlore.dev>
References: <419291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419291#issuecomment-3053727385
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems one option is to use the `configureFlagsArray`:
> 
> ```nix
>   preConfigure = ''
>     configureFlagsArray+=(
>       "--with-udevrule=OWNER=\"root\", GROUP=\"myusergroup\", MODE=\"0660\""
>     )
>   '';
> ```

The spacing afaik does not matter, I think the way you've already done it is perfectly fine.
