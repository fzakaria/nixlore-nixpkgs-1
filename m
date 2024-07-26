From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Fri, 26 Jul 2024 15:30:56 +0000
Message-ID: <326765.rc1693261450@nixpkgs.nixlore.dev>
In-Reply-To: <326765.patch.93c34c9b98bb@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev> <326765.patch.93c34c9b98bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#discussion_r1693261450
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -211,6 +211,14 @@ merging is handled.
>      definitions cannot be merged. The regular expression is processed
>      using `builtins.match`.
>  
> +## Network types {#sec-option-types-network}
> +
> +Types used in the network library.
> +
> +`types.ipv6AddrStr`

```suggestion
`types.ipv6Addr`
```
I think we should just use the name without str since there is no other version we need to differentiate from.
