From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Fri, 15 Dec 2023 14:58:13 +0000
Message-ID: <274212.rc1428069088@nixpkgs.nixlore.dev>
In-Reply-To: <274212.patch.f6813efd67f2@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev> <274212.patch.f6813efd67f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#discussion_r1428069088
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
> @@ -3,11 +3,11 @@
> [...]
> -  version = "3.0.1";
> +  version = "3.1.3";
>  
>    src = fetchurl {
> -    url = "https://download.todesktop.com/210203cqcj00tw1/morgen-${version}.deb";
> -    sha256 = "sha256-lj+V5mntZzED2ZS62Uwlt/vTXwSuwzXeuEw8y/bA6og=";
> +    url = "https://download.todesktop.com/210203cqcj00tw1/morgen-3.1.3-build-231204j94ts21rg.deb";
> +    sha256 = "sha256-R7yqELmnCz9v9xSuL/1rhTQpfax/PDV6CM4Q7bbsk7c=";

```suggestion
    hash = "sha256-R7yqELmnCz9v9xSuL/1rhTQpfax/PDV6CM4Q7bbsk7c=";
```

Small fix
