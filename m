From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cdecl: adopt, migrate to by-name, reformat, modernize, update source, 2.5 -> 2.5-unstable-2024-05-07, add check phase
Date: Wed, 08 May 2024 18:20:49 +0000
Message-ID: <309718.rc1594459209@nixpkgs.nixlore.dev>
In-Reply-To: <309718.rc1594314838@nixpkgs.nixlore.dev>
References: <309718@nixpkgs.nixlore.dev> <309718.rc1594314838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309718#discussion_r1594459209
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  buildInputs = [
> +    gcc
> +    bison
> +    flex
> +    readline
> +    ncurses
> +  ];

It broke for darwin, so i'll try `"CC=${stdenv.cc.targetPrefix}cc"`
