From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kryptor: .NET 6 -> 8
Date: Mon, 09 Dec 2024 23:44:11 +0000
Message-ID: <363629.rc1876919276@nixpkgs.nixlore.dev>
In-Reply-To: <363629.rc1876867583@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev> <363629.rc1876867583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629#discussion_r1876919276
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
> @@ -11,25 +13,35 @@ buildDotnetModule rec {
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru = {
> +    updateScript = ./update.sh;
> +  };
>  
>    meta = {
>      changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";

Yup, guess so :(
