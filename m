From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Thu, 26 Dec 2024 21:50:33 +0000
Message-ID: <368404.rc1898120860@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898117020@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898117020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898120860
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  outputs = [
> +    "out"
> +    "terminfo"
> +    "shell_integration"
> +    "vim"
> +  ];
> +
> +  checkPhase = ''

~~You can more specifically add additional flags via `zigCheckFlags`~~ nm if `-Doptimize=Debug` is necessary @pluiedev is correct

https://github.com/NixOS/nixpkgs/blob/6437a6b9b705c28904bfda98977a3f9fe451744c/pkgs/development/compilers/zig/0.13/setup-hook.sh#L24-L35
