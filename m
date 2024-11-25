From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ncmpc: 0.49 -> 0.51
Date: Mon, 25 Nov 2024 08:28:57 +0000
Message-ID: <353958.rc1856102426@nixpkgs.nixlore.dev>
In-Reply-To: <353958.patch.8a8bce8b04a5@nixpkgs.nixlore.dev>
References: <353958@nixpkgs.nixlore.dev> <353958.patch.8a8bce8b04a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353958#discussion_r1856102426
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncmpc/package.nix b/pkgs/by-name/nc/ncmpc/package.nix
> @@ -1,44 +1,63 @@
> [...]
> +    ninja
> +    pkg-config
> +    gettext
> +    sphinx
> +  ];
>  
>    mesonFlags = [
>      "-Dlirc=disabled"

nit
```suggestion
    (lib.mesonEnable "lirc" false)
```
