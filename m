From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Fri, 26 Jul 2024 15:34:54 +0000
Message-ID: <326765.rc1693266417@nixpkgs.nixlore.dev>
In-Reply-To: <326765.patch.83405ebf0d00@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev> <326765.patch.83405ebf0d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#discussion_r1693266417
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -5,45 +5,43 @@ in
> [...]
> -      - [addr] An IPv6 address with optional prefix length.
> +      addrStr
> +      : A string version of IPv6 address with optional prefix length.
>      */
> -    fromString =
> -      addr:
> +    isValidIpStr =
> +      addrStr:

Why are you removing the fromString function?
