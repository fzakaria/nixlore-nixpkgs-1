From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domino-chain: init at 1.1
Date: Wed, 30 Oct 2024 10:46:20 +0000
Message-ID: <315862.rc1822351477@nixpkgs.nixlore.dev>
In-Reply-To: <315862.patch.383adab9e0e6@nixpkgs.nixlore.dev>
References: <315862@nixpkgs.nixlore.dev> <315862.patch.383adab9e0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315862#discussion_r1822351477
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/domino-chain/package.nix b/pkgs/by-name/do/domino-chain/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-I${lib.getDev SDL2}/include/SDL2"
> +    "-I${lib.getDev SDL2_mixer}/include/SDL2"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Rearrange dominoes on different platforms to start a chain reaction. https://domino-chain.gitlab.io";

```suggestion
    description = "Rearrange dominoes on different platforms to start a chain reaction.";
```
