From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grap: fix build
Date: Sun, 27 Oct 2024 14:44:12 +0000
Message-ID: <350401.rc1818115816@nixpkgs.nixlore.dev>
In-Reply-To: <350401.rc1818021787@nixpkgs.nixlore.dev>
References: <350401@nixpkgs.nixlore.dev> <350401.rc1818021787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350401#discussion_r1818115816
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grap/package.nix b/pkgs/by-name/gr/grap/package.nix
> @@ -9,25 +9,29 @@
> [...]
>      repo = "grap";
> -    rev = "v${version}";
> -    sha256 = "1fkdi7adfffxg1k4h6r9i69i3wi93s44c1j4cvr69blxsfh0mcnc";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-zLIKoNOdrmTyZkQGRogeKfIRk4kpG0hmeN0519SJbbo=";
>    };
>  
> +  python = (python3.withPackages (ps: with ps; [ setuptools ]));

@Aleksanaa Done.
