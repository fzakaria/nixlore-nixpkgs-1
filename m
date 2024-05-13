From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 13 May 2024 17:39:44 +0000
Message-ID: <299409.rc1598826680@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.b871844aa09c@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.b871844aa09c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1598826680
X-GitHub-Login: Pamplemousse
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

I am not really familiar with the documentation syntax, but it looks like L19-21 content redundant with documentation of function below... Does it really need to be duplicated?
