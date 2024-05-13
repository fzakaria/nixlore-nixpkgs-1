From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: 1.1.1 -> 1.1.2
Date: Mon, 13 May 2024 03:59:03 +0000
Message-ID: <311237.rc1597842314@nixpkgs.nixlore.dev>
In-Reply-To: <311237.rc1597834318@nixpkgs.nixlore.dev>
References: <311237@nixpkgs.nixlore.dev> <311237.rc1597834318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311237#discussion_r1597842314
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fzf-tab/default.nix b/pkgs/shells/zsh/zsh-fzf-tab/default.nix
> @@ -81,11 +81,11 @@ in stdenv.mkDerivation rec {
> [...]
> +  meta = {
>      homepage = "https://github.com/Aloxaf/fzf-tab";
>      description = "Replace zsh's default completion selection menu with fzf!";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ vonfry ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ vonfry ];

>  I would be glad to remove you if you don't want to maintain the package though(and no hard feelings if you do! 

If you don't want to be a maintainer, please keep me as one continuously.
