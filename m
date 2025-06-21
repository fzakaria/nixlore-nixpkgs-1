From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Sat, 21 Jun 2025 10:29:29 +0000
Message-ID: <418219.rc2160000669@nixpkgs.nixlore.dev>
In-Reply-To: <418219.rc2159996394@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev> <418219.rc2159996394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#discussion_r2160000669
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podget/package.nix b/pkgs/by-name/po/podget/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +        gawk
> +        iconv
> +        wget
> +      ]
> +    }
> +  '';
> +
> +  meta = with lib; {

removing ```with lib;``` breaks lines 57+
