From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Sun, 20 Apr 2025 16:37:39 +0000
Message-ID: <400104.rc2051762085@nixpkgs.nixlore.dev>
In-Reply-To: <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev> <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#discussion_r2051762085
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -31,15 +31,15 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "coredns";
>      repo = "coredns";
> -    rev = "v${version}";
> -    sha256 = "sha256-8LZMS1rAqEZ8k1IWSRkQ2O650oqHLP0P31T8oUeE4fw=";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-ALGQWUUvSGXbsOoLW5e62lPv3JU5WvJMeZYkEWiRhu4=";

```suggestion
    hash = "sha256-ALGQWUUvSGXbsOoLW5e62lPv3JU5WvJMeZYkEWiRhu4=";
```
