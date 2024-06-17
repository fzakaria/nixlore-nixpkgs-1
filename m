From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgbds: 0.6.1 -> 0.7.0
Date: Mon, 17 Jun 2024 07:12:43 +0000
Message-ID: <319767.rc1642291517@nixpkgs.nixlore.dev>
In-Reply-To: <319767.patch.f564dbf8af85@nixpkgs.nixlore.dev>
References: <319767@nixpkgs.nixlore.dev> <319767.patch.f564dbf8af85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319767#discussion_r1642291517
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rgbds/default.nix b/pkgs/development/compilers/rgbds/default.nix
> @@ -2,15 +2,18 @@
> [...]
> -  version = "0.6.1";
> +  version = "0.7.0";
>    src = fetchFromGitHub {
>      owner = "gbdev";
>      repo = "rgbds";
>      rev = "v${version}";
> -    sha256 = "sha256-3mx4yymrOQnP5aJCzPWl5G96WBxt1ixU6tdzhhOsF04=";
> +    sha256 = "sha256-aktKJlwXpHpjSFxoz5wZJPGWZIcn4ax5iBP0GQEux78=";

```suggestion
    hash = "sha256-aktKJlwXpHpjSFxoz5wZJPGWZIcn4ax5iBP0GQEux78=";
```
