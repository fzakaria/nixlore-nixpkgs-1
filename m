From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdq: init at 0.3.1
Date: Fri, 28 Feb 2025 06:15:40 +0000
Message-ID: <385510.rc1974850318@nixpkgs.nixlore.dev>
In-Reply-To: <385510.rc1974517249@nixpkgs.nixlore.dev>
References: <385510@nixpkgs.nixlore.dev> <385510.rc1974517249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385510#discussion_r1974850318
X-GitHub-Login: DimitarNestorov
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

Will do after next release is published https://github.com/yshavit/mdq/issues/222
