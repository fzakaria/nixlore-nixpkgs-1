From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:09:32 +0000
Message-ID: <299409.rc1557925699@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.24c77dad358c@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.24c77dad358c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1557925699
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/README.md b/lib/network/README.md
> @@ -0,0 +1,33 @@
> [...]
> +`IPv4Address`
> +
> +An attribute set with these values:
> +
> +- `cidr`: A CIDR.
> +- `address`: An IP address.
> +- `prefixLength`: A prefix length.
> +- `subnetMask`: A subnet mask.

It doesn't sound like this is internal, in which case it shouldn't be here but rather in the user documentation (which you can put at the top of the `default.nix`, like [here](https://github.com/NixOS/nixpkgs/blob/master/lib/fileset/default.nix#L1)) :)
