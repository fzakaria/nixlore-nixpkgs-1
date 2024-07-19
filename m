From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Fri, 19 Jul 2024 18:05:16 +0000
Message-ID: <324894.rc1684758952@nixpkgs.nixlore.dev>
In-Reply-To: <324894.rc1680668305@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.rc1680668305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1684758952
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undetected-chromedriver/package.nix b/pkgs/by-name/un/undetected-chromedriver/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "undetected-chromedriver";
> +
> +  nativeBuildInputs = old.nativeBuildInputs ++ [
> +    (python3.withPackages (ps: [ ps.undetected-chromedriver ]))
> +  ];
> +
> +  postPatch = ''
> +    export HOME=$(mktemp -d)

Yeah, I got that after looking at the binary expression.
