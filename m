From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c3c: 0.5.5 -> 0.6.1
Date: Sun, 28 Jul 2024 08:05:44 +0000
Message-ID: <330456.rc1694161243@nixpkgs.nixlore.dev>
In-Reply-To: <330456.patch.817eb5cf2299@nixpkgs.nixlore.dev>
References: <330456@nixpkgs.nixlore.dev> <330456.patch.817eb5cf2299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330456#discussion_r1694161243
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -1,23 +1,24 @@
> [...]
> -  version = "0.5.5";
> +  version = "0.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "c3lang";
>      repo = "c3c";
> -    rev = "refs/tags/${finalAttrs.version}";
> +    rev = "v${finalAttrs.version}";

please leave `refs/tags` as it is. See https://discourse.nixos.org/t/why-is-the-r-ryantm-bot-using-refs-tags-in-the-version/20519/5
