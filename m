From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satty: add shell completions
Date: Mon, 01 Jan 2024 19:15:21 +0000
Message-ID: <277576.rc1439073561@nixpkgs.nixlore.dev>
In-Reply-To: <277576.rc1439047992@nixpkgs.nixlore.dev>
References: <277576@nixpkgs.nixlore.dev> <277576.rc1439047992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277576#discussion_r1439073561
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
> @@ -43,6 +45,11 @@ rustPlatform.buildRustPackage rec {
> 
>    postInstall = ''
>      install -Dt $out/share/icons/hicolor/scalable/apps/ assets/satty.svg
> +
> +    installShellCompletion --cmd satty \
> +      --bash <(cat completions/satty.bash) \
> +      --fish <(cat completions/satty.fish) \
> +      --zsh <(cat completions/_satty)

Fixed :+1:
