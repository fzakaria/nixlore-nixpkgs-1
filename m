From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] color-scheme-generator: init at 0.9.2.1
Date: Mon, 09 Dec 2024 02:11:20 +0000
Message-ID: <362977.rc1875181253@nixpkgs.nixlore.dev>
In-Reply-To: <362977.r2487495499@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev> <362977.r2487495499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977#discussion_r1875181253
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    maintainers = [
> +      {
> +        name = "Fabio J. Matos Nieves";
> +        email = "fabio.matos999@gmail.com";
> +        githubId = "70602908";
> +        github = "nikolaizombie1";
> +      }
> +    ];

```suggestion
    maintainers = with lib.maintainers; [ nikolaizombie1 ];
```
We don't really inline things like this. You should instead make a separate commit adding yourself to [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), per our [contributing guide](https://github.com/NixOS/nixpkgs/blob/239a55c50ac48b22175722b62a7f79e211cf5fd3/CONTRIBUTING.md#commit-conventions)
