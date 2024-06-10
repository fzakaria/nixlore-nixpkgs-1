From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davmail: 6.2.0 -> 6.2.2
Date: Mon, 10 Jun 2024 07:46:24 +0000
Message-ID: <317735.rc1632750459@nixpkgs.nixlore.dev>
In-Reply-To: <317735.patch.cba01c8e41ac@nixpkgs.nixlore.dev>
References: <317735@nixpkgs.nixlore.dev> <317735.patch.cba01c8e41ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317735#discussion_r1632750459
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/davmail/default.nix b/pkgs/applications/networking/davmail/default.nix
> @@ -16,17 +16,17 @@
> [...]
>    pname = "davmail";
> -  version = "6.2.0";
> +  version = "6.2.2";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/${pname}/${version}/${pname}-${version}-${toString rev}.zip";
> -    sha256 = "sha256-FatB0t/BhZRMofYE0KD5LDYGjDQ8hriIszKJP8qNvhw=";
> +    sha256 = "sha256-45paGy6SfUFXK6vY8L4tHFYiio1/5ah9vTyGImdgwHI=";

```suggestion
    hash = "sha256-45paGy6SfUFXK6vY8L4tHFYiio1/5ah9vTyGImdgwHI=";
```
