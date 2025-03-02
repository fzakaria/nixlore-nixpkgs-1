From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdq: init at 0.3.1
Date: Sun, 02 Mar 2025 17:00:20 +0000
Message-ID: <385510.rc1976671957@nixpkgs.nixlore.dev>
In-Reply-To: <385510.rc1974517249@nixpkgs.nixlore.dev>
References: <385510@nixpkgs.nixlore.dev> <385510.rc1974517249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385510#discussion_r1976671957
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdq/package.nix b/pkgs/by-name/md/mdq/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "mdq";
> +    tag = "v${version}";
> +    hash = "sha256-0KymmQ6uCViwB2TJ0Uj6dxaH26qbtvZ30hmzb+HwEuc=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-PJW4ByZ19jqQl6Yj07Shtnnd0x66BWz32A/P7oWUZbM=";
> +

Funny. No problem. Thanks.
