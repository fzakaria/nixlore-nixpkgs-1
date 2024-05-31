From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itools: init at 1.1
Date: Fri, 31 May 2024 15:01:40 +0000
Message-ID: <315797.rc1622560709@nixpkgs.nixlore.dev>
In-Reply-To: <315797.patch.57814866676a@nixpkgs.nixlore.dev>
References: <315797@nixpkgs.nixlore.dev> <315797.patch.57814866676a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315797#discussion_r1622560709
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itools/package.nix b/pkgs/by-name/it/itools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "arabeyes-org";
> +    repo = "itools";
> +    rev = finalAttrs.version;
> +    hash = "sha256-DxTZaq2SlEmy9k7iAdjctpPkk+2rIaF+xEcfXj/ERWw=";
> +  };
> +
> +  preConfigure = ''
> +    autoreconf -f -i

Have you tried `autoreconfHook` (in `nativeBuildInputs`)?
