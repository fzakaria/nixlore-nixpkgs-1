From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-graft, gg: merge duplicated package
Date: Fri, 07 Mar 2025 09:05:33 +0000
Message-ID: <387824.rc1984700252@nixpkgs.nixlore.dev>
In-Reply-To: <387824.rc1984685400@nixpkgs.nixlore.dev>
References: <387824@nixpkgs.nixlore.dev> <387824.rc1984685400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387824#discussion_r1984700252
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-graft/package.nix b/pkgs/by-name/go/go-graft/package.nix
> @@ -8,20 +13,36 @@ buildGoModule rec {
> [...]
> +    --fish completion/fish/gg.fish \
> +    --zsh completion/zsh/_gg
> +  '';
>  
>    meta = with lib; {
>      description = "Command-line tool for one-click proxy in your research and development without installing v2ray or anything else";
>      homepage = "https://github.com/mzz2017/gg";
>      license = licenses.agpl3Plus;

Oh, that should be my mistake. Just change it to agpl3Only.
