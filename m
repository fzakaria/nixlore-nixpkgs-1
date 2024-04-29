From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Mon, 29 Apr 2024 20:19:35 +0000
Message-ID: <307792.rc1583696732@nixpkgs.nixlore.dev>
In-Reply-To: <307792.r2029528676@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.r2029528676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1583696732
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
> @@ -55,14 +56,14 @@
> [...]
> -      version = "0.6.2.1-unstable-2023-11-18";
> +      version = "0.6.3";
>        src = fetchFromGitHub {
>          owner = "letoram";
>          repo = "arcan";
> -        rev = "0950ee236f96a555729498d0fdf91c16901037f5";
> -        hash = "sha256-TxadRlidy4KRaQ4HunPO6ISJqm6JwnMRM8y6dX6vqJ4=";
> +        rev = version;

```suggestion
        rev = letoram-arcan.version;
```

Because [rec is evil](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec)
