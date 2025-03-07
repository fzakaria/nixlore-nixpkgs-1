From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-graft, gg: merge duplicated package
Date: Fri, 07 Mar 2025 08:55:04 +0000
Message-ID: <387824.rc1984685400@nixpkgs.nixlore.dev>
In-Reply-To: <387824.patch.2270999fd0b5@nixpkgs.nixlore.dev>
References: <387824@nixpkgs.nixlore.dev> <387824.patch.2270999fd0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387824#discussion_r1984685400
X-GitHub-Login: oluceps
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

I have some questions about the license filled here. The repository's license file indicates that it seems to be [agpl3Only](https://github.com/mzz2017/gg?tab=AGPL-3.0-1-ov-file#readme). CC @XYenon
