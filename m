From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capypdf: init at 0.14.0
Date: Wed, 01 Jan 2025 15:21:51 +0000
Message-ID: <368446.rc1900417418@nixpkgs.nixlore.dev>
In-Reply-To: <368446.patch.f8a7fca83294@nixpkgs.nixlore.dev>
References: <368446@nixpkgs.nixlore.dev> <368446.patch.f8a7fca83294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368446#discussion_r1900417418
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capypdf/package.nix b/pkgs/by-name/ca/capypdf/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libjpeg
> +    libtiff
> +    zlib
> +  ];
> +
> +  meta = {
> +    description = "A fully color managed PDF generation library";
> +    homepage = "https://github.com/jpakkane/capypdf";

```suggestion
    inherit (finalAttrs.src.meta) homepage;
```
