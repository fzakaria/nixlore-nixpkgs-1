From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: 0.12.1 -> 1.0.0
Date: Thu, 26 Jun 2025 05:58:36 +0000
Message-ID: <420112.rc2168192166@nixpkgs.nixlore.dev>
In-Reply-To: <420112.patch.1cde5d5abbfa@nixpkgs.nixlore.dev>
References: <420112@nixpkgs.nixlore.dev> <420112.patch.1cde5d5abbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420112#discussion_r2168192166
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutgen/package.nix b/pkgs/by-name/lu/lutgen/package.nix
> @@ -4,31 +4,46 @@
> [...]
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "ozwaldorf";
>      repo = "lutgen-rs";
> -    rev = "v${version}";
> -    hash = "sha256-JFVDiq53AZhiTqEXplCuKoATxeHp/HDJ8p0a6WzVq6I=";
> +    rev = "lutgen-v${version}";

```suggestion
    tag = "lutgen-v${version}";
```
new fetcher feature
