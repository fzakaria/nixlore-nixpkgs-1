From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.70.1 -> 1.71.1
Date: Wed, 31 Jul 2024 08:14:56 +0000
Message-ID: <331137.rc1698093482@nixpkgs.nixlore.dev>
In-Reply-To: <331137.patch.cf1df147c5d4@nixpkgs.nixlore.dev>
References: <331137@nixpkgs.nixlore.dev> <331137.patch.cf1df147c5d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331137#discussion_r1698093482
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -53,13 +53,13 @@ let
> [...]
> +  version = "1.71.1";
>  
>    src = fetchFromGitHub {
>      owner = "LostRuins";
>      repo = "koboldcpp";
>      rev = "refs/tags/v${finalAttrs.version}";
> -    sha256 = "sha256-wtSkmjx5mzESMvIflqH+QEavH5oeBgKBz8/JjU+CASo=";
> +    sha256 = "sha256-69iqpXzG9NXrqv08lJ36hlHWXwXUJs6yqcaGr32cHPw=";

`sha256` should be changed to `hash` (see https://github.com/NixOS/nixpkgs/issues/325892)

```suggestion
    hash = "sha256-69iqpXzG9NXrqv08lJ36hlHWXwXUJs6yqcaGr32cHPw=";
```
