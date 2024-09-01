From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale-ls: 0.3.7-unstable-2024-03-13 -> 0.3.8
Date: Sun, 01 Sep 2024 10:52:22 +0000
Message-ID: <338659.rc1740064623@nixpkgs.nixlore.dev>
In-Reply-To: <338659.patch.9541169581ae@nixpkgs.nixlore.dev>
References: <338659@nixpkgs.nixlore.dev> <338659.patch.9541169581ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338659#discussion_r1740064623
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "0.3.8";
>  
>    src = fetchFromGitHub {
>      owner = "errata-ai";
>      repo = "vale-ls";
> -    rev = "473e16bc88ec48b35e2bd208adc174878c4d5396";
> -    hash = "sha256-ywJsnWMc9NSjYjsK6SXdMAQl+hcP+KQ7Xp1A99aeqAg=";
> +    rev = "v0.3.8";

```suggestion
    rev = "refs/tags/v${version}";
```
