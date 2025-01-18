From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earbuds: disable updateScript
Date: Sat, 18 Jan 2025 13:57:38 +0000
Message-ID: <374592.rc1921069350@nixpkgs.nixlore.dev>
In-Reply-To: <374592.patch.9c9e6621cc40@nixpkgs.nixlore.dev>
References: <374592@nixpkgs.nixlore.dev> <374592.patch.9c9e6621cc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374592#discussion_r1921069350
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
> @@ -54,9 +54,9 @@ rustPlatform.buildRustPackage {
> [...]
>    # doInstallCheck = true;
>  
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  # passthru = {
> +  #   updateScript = nix-update-script { };
> +  # };

```suggestion
```
