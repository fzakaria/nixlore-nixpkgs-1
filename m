From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] desed: 1.2.1 -> 1.2.2
Date: Tue, 15 Oct 2024 17:35:32 +0000
Message-ID: <348746.rc1801640773@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746#discussion_r1801640773
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
> @@ -3,22 +3,21 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-z2qv394C0GhQC21HuLyvlNjrM65KFEZh1XLj+Y/B9ZM=";
> +  cargoHash = "sha256-g9vc7FBiFRd9tS72YdL6IQ3dTYpyXnaND7MchO/Gfgg=";
>  
>    meta = {
> -    changelog = "https://github.com/SoptikHa2/desed/releases/tag/v1.2.1";
> +    changelog = "https://github.com/SoptikHa2/desed/releases/tag/v1.2.2";

```suggestion
    changelog = "https://github.com/SoptikHa2/desed/releases/tag/v${version}";
```
