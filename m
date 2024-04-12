From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Fri, 12 Apr 2024 03:55:55 +0000
Message-ID: <299409.rc1561982816@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1558000738@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1558000738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1561982816
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +    */
> +    _parse = address: prefixLength: {
> +      cidr = concatStringsSep "/" [
> +        address
> +        prefixLength
> +      ];
> +      inherit address prefixLength;
> +      subnetMask = _prefixToSubnetMask prefixLength;

Sure. Done
