From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Wed, 26 Jun 2024 20:15:20 +0000
Message-ID: <318712.rc1655463012@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1655463012
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      - [addr] An IPv6 address with optional prefix length.
> +    */
> +    fromString =
> +      addr:
> +      let
> +        api = "lib.network.ipv6.fromString";
> +
> +        splittedAddr = _ipv6.split api addr;

Please remove the "api" part.
