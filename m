From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbg: init at 0.2.0
Date: Tue, 24 Jun 2025 15:17:47 +0000
Message-ID: <371106.rc2164303784@nixpkgs.nixlore.dev>
In-Reply-To: <371106.r2954326221@nixpkgs.nixlore.dev>
References: <371106@nixpkgs.nixlore.dev> <371106.r2954326221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371106#discussion_r2164303784
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zbg/default.nix b/pkgs/development/ocaml-modules/zbg/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    ansiterminal
> +    core
> +    core_unix
> +    ppx_assert
> +    ppx_deriving
> +    ppx_inline_test
> +    ppx_jane
> +  ];

move this below src, please
