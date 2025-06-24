From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbg: init at 0.2.0
Date: Tue, 24 Jun 2025 15:17:36 +0000
Message-ID: <371106.rc2164303327@nixpkgs.nixlore.dev>
In-Reply-To: <371106.rc1903543502@nixpkgs.nixlore.dev>
References: <371106@nixpkgs.nixlore.dev> <371106.rc1903543502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371106#discussion_r2164303327
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zbg/default.nix b/pkgs/development/ocaml-modules/zbg/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    ppx_inline_test
> +    ppx_jane
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "chshersh";
> +    repo = "zbg";
> +    rev = "9fa381bd0301027e5ac25ef157b6c0075c00f6f2";

Yes, please do, that is nixpkgs convention.
