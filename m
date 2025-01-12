From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lha: unstable-2021-01-07 -> unstable-2024-11-27
Date: Sun, 12 Jan 2025 04:32:17 +0000
Message-ID: <372014.rc1912365336@nixpkgs.nixlore.dev>
In-Reply-To: <372014.patch.fd1cc0746a81@nixpkgs.nixlore.dev>
References: <372014@nixpkgs.nixlore.dev> <372014.patch.fd1cc0746a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372014#discussion_r1912365336
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lh/lha/package.nix b/pkgs/by-name/lh/lha/package.nix
> @@ -7,27 +7,30 @@
> [...]
> +    rev = "26b71be85a762098bdeb95f4533045c7dad86f31";
> +    hash = "sha256-jiYTBqDXvxTdrvHYaK+1eo4xIpl+B9ZljhBBYD0BGzQ=";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> -  meta = with lib; {
> +  meta = {

Could you add `meta.homepage`?
https://github.com/jca02266/lha
