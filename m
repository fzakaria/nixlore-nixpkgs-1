From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2ttf: init at 2.0-unstable-2016-07-03
Date: Fri, 10 May 2024 11:19:11 +0000
Message-ID: <310328.rc1596630395@nixpkgs.nixlore.dev>
In-Reply-To: <310328.rc1596623341@nixpkgs.nixlore.dev>
References: <310328@nixpkgs.nixlore.dev> <310328.rc1596623341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310328#discussion_r1596630395
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bd/bdf2ttf/package.nix b/pkgs/by-name/bd/bdf2ttf/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Convert BDF font file to TTF (embed bitmap as is, not convert to vector)";
> +    homepage = "https://github.com/koron/bdf2ttf";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ners ];
> +    platforms = lib.platforms.all;

also can the commit message also be updated to match the version? (i.e. 2.0-unstable-... instead of unstable-...)?
