From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: init at 0.4.0
Date: Fri, 05 Jul 2024 13:59:48 +0000
Message-ID: <324393.rc1666845892@nixpkgs.nixlore.dev>
In-Reply-To: <324393.rc1666212152@nixpkgs.nixlore.dev>
References: <324393@nixpkgs.nixlore.dev> <324393.rc1666212152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324393#discussion_r1666845892
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "chmouel";
> +    repo = "raffi";
> +    rev = "v${version}";
> +    hash = "sha256-i4PM82vGb9Z2pwW006114/h9crokVLUpLxNjr7tgAU8=";
> +  };
> +
> +  cargoHash = "sha256-DS56H2XjEgdXC9TKLjwyfLpFHB9dUThhr8pNFEJuAZE=";
> +

Thanks for reviewing - I was wondering about this but couldn't articulate it into words.
