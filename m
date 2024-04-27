From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.10.0 -> 6.11.1
Date: Sat, 27 Apr 2024 09:57:30 +0000
Message-ID: <307073.rc1581784047@nixpkgs.nixlore.dev>
In-Reply-To: <307073.rc1581744134@nixpkgs.nixlore.dev>
References: <307073@nixpkgs.nixlore.dev> <307073.rc1581744134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307073#discussion_r1581784047
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/stm32/stm32cubemx/default.nix b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
> @@ -13,11 +13,11 @@ let
> [...]
>      pname = "stm32cubemx";
> -    version = "6.10.0";
> +    version = "6.11.1";
>  
>      src = fetchzip {
>        url = "https://sw-center.st.com/packs/resource/library/stm32cube_mx_v${builtins.replaceStrings ["."] [""] version}-lin.zip";
> -      sha256 = "sha256-B5Sf+zM7h9BiFqDYrLS0JdqZi3dGy6H9gAaJIN3izeM=";
> +      sha256 = "sha256-By9T43GLM1J63TkRi3kl05h1RflBorU1QHgYOrXQ9N0=";

Done.
