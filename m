From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Tue, 11 Mar 2025 09:52:39 +0000
Message-ID: <380807.rc1988847075@nixpkgs.nixlore.dev>
In-Reply-To: <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1988847075
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,40 @@
> [...]
>      homepage = "https://shenlanguage.org";
>      description = "Port of Shen running on Steel Bank Common Lisp";
> -    changelog = "https://github.com/Shen-Language/shen-cl/raw/v${version}/CHANGELOG.md";
> +    changelog = "https://shenlanguage.org/download.html#kernel";
>      platforms = sbcl.meta.platforms;
> -    maintainers = with maintainers; [ bsima ];
> -    broken = true;
> +    maintainers = [ maintainers.hakujin ];

Nit: `with lib.maintainers;` is often used to make it easier to add more maintainers
