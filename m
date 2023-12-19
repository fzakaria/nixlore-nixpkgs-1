From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Tue, 19 Dec 2023 13:54:49 +0000
Message-ID: <274804.rc1431436435@nixpkgs.nixlore.dev>
In-Reply-To: <274804.rc1430142875@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.rc1430142875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1431436435
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -5,6 +5,8 @@
>  , ch4backend
>  # Process manager to build
>  , withPm ? "hydra:gforker"
> +, pmix
> +, pmixSupport ? true

No, I meant `--with-pm`, because on the current master it defaults to `hydra:gforker`: https://github.com/NixOS/nixpkgs/blob/6b43e4b0bc862d2e6a2ad18731ee93bcf899c93a/pkgs/development/libraries/mpich/default.nix#L7

I interpreted this as "build with the support for both"

Thanks for the info about `--with-pmix` though
