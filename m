From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2ttf: init at 2.0-unstable-2016-07-03
Date: Thu, 09 May 2024 13:18:59 +0000
Message-ID: <310328.rc1595442905@nixpkgs.nixlore.dev>
In-Reply-To: <310328.r2047940552@nixpkgs.nixlore.dev>
References: <310328@nixpkgs.nixlore.dev> <310328.r2047940552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310328#discussion_r1595442905
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bdf2ttf/default.nix b/pkgs/tools/misc/bdf2ttf/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Convert BDF font file to TTF (embed bitmap as is, not conver to vector)";
> +    homepage = "https://github.com/koron/bdf2ttf";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ners ];
> +    platforms = platforms.all;

```suggestion
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ners ];
    platforms = lib.platforms.all;
```
