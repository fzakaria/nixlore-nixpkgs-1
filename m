From: "d4ilyrun" <d4ilyrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: darwin support, add maintainer
Date: Fri, 21 Jun 2024 15:40:08 +0000
Message-ID: <321539.rc1649132550@nixpkgs.nixlore.dev>
In-Reply-To: <321539.rc1649111305@nixpkgs.nixlore.dev>
References: <321539@nixpkgs.nixlore.dev> <321539.rc1649111305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321539#discussion_r1649132550
X-GitHub-Login: d4ilyrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
> @@ -1,39 +1,22 @@
> [...]
> +    maintainers = with maintainers; [
> +      d4ilyrun
> +      matteopacini
> +    ];
>      mainProgram = "miru";
>  
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" ] ++ platforms.darwin;

Ok perfect then 😄
