From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Sat, 01 Jun 2024 08:21:48 +0000
Message-ID: <311935.rc1623176319@nixpkgs.nixlore.dev>
In-Reply-To: <311935.rc1623174952@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev> <311935.rc1623174952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1623176319
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wideriver/package.nix b/pkgs/by-name/wi/wideriver/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    wayland-scanner

You are right, since this tool just generates glue code for compilation.
