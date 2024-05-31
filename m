From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.9.1 -> 4.10
Date: Fri, 31 May 2024 09:54:54 +0000
Message-ID: <315714.rc1622140538@nixpkgs.nixlore.dev>
In-Reply-To: <315714.rc1620580824@nixpkgs.nixlore.dev>
References: <315714@nixpkgs.nixlore.dev> <315714.rc1620580824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315714#discussion_r1622140538
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
> @@ -39,7 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    doctest
> +    fmt
> +    perl
> +    xxHash
> +  ];
>    buildInputs = [ zstd ];
>  
>    cmakeFlags = [

Done! Thank you both!
