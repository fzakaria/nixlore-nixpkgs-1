From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feh: 3.10.1 -> 3.10.2
Date: Wed, 17 Jan 2024 15:45:53 +0000
Message-ID: <281433.rc1455903060@nixpkgs.nixlore.dev>
In-Reply-To: <281433.patch.2dc76c4e8150@nixpkgs.nixlore.dev>
References: <281433@nixpkgs.nixlore.dev> <281433.patch.2dc76c4e8150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281433#discussion_r1455903060
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
> @@ -1,38 +1,40 @@
> [...]
> +  version = "3.10.2";
>  
>    src = fetchFromGitHub {
>      owner = "derf";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-1dz04RcaoP79EoE+SsatXm2wMRCbNnmAzMECYk3y3jg=";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "feh";
```
