From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Fri, 12 Apr 2024 00:03:00 +0000
Message-ID: <299409.rc1561868572@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1557925699@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1557925699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1561868572
X-GitHub-Login: djacu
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

Done! Thanks for the feedback; helps me understand how the libraries are structured and organized.
