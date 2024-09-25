From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almo: init at 0.9.5-alpha
Date: Wed, 25 Sep 2024 14:40:54 +0000
Message-ID: <343864.rc1775369020@nixpkgs.nixlore.dev>
In-Reply-To: <343864.rc1774829229@nixpkgs.nixlore.dev>
References: <343864@nixpkgs.nixlore.dev> <343864.rc1774829229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343864#discussion_r1775369020
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/almo/package.nix b/pkgs/by-name/al/almo/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [
> +    gcc
> +    python312Packages.pybind11
> +  ];
> +
> +  buildPhase = ''
> +    make all
> +  '';

I forgot about pre hook and post hook, thank you very much.
