From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resgate: 1.7.5 -> 1.8.0
Date: Wed, 10 Jul 2024 10:33:37 +0000
Message-ID: <324466.rc1672032953@nixpkgs.nixlore.dev>
In-Reply-To: <324466.patch.2e3e4c5db708@nixpkgs.nixlore.dev>
References: <324466@nixpkgs.nixlore.dev> <324466.patch.2e3e4c5db708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324466#discussion_r1672032953
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/resgate/default.nix b/pkgs/servers/resgate/default.nix
> @@ -5,16 +5,16 @@
> [...]
> +  version = "1.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "resgateio";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-CAK2BjHa/l4cAWUKL0hGjqKi/Cdg+/K/MlnDreB69YE=";
> +    hash = "sha256-/1AJ1jqTYl2789VWBQaJ5hyg2pUG9kNprtX/sBydvgs=";

```suggestion
    hash = "sha256-HQgBWH6dqfmAfKMezUjPbwXif8bqAClns589la2lBVA=";
```
