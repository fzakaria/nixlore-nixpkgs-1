From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 13 May 2024 20:03:50 +0000
Message-ID: <299409.rc1599021019@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1598826680@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1598826680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1599021019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  This is an attribute set with these values:
> +
> +  - `cidr`: A CIDR.
> +  - `address`: An IP address.
> +  - `prefixLength`: A prefix length.
> +  - `subnetMask`: A subnet mask.
> +
> +  - [`lib.network.ipv4.fromCidrString`](#function-library-lib.network.ipv4.fromCidrString):

I think `fromCidrString` was not meant to be part of the above list.
