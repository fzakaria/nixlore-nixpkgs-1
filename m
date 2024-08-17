From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meteor-git: init at 0.22.0 (and add self to maintainer-list.nix)
Date: Sat, 17 Aug 2024 08:06:16 +0000
Message-ID: <335282.rc1720734199@nixpkgs.nixlore.dev>
In-Reply-To: <335282.patch.b54552aa3fa5@nixpkgs.nixlore.dev>
References: <335282@nixpkgs.nixlore.dev> <335282.patch.b54552aa3fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335282#discussion_r1720734199
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meteor-git/package.nix b/pkgs/by-name/me/meteor-git/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-aY/gOKvcKtOnL4FI2SM339LU4HoWYCq0W9mK2GyMqso=";
> +  };
> +
> +  vendorHash = "sha256-jKd/eJwp5SZvTrP3RN7xT7ibAB0PQondGR3RT+HQXIo=";
> +
> +  meta = {
> +    description = "A highly configurable CLI tool for writing conventional commits ";

According to the [recommendations for meta attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) the description should not start with an article and avoid subjective language.
```suggestion
    description = "Configurable CLI tool for writing conventional commits ";
```
