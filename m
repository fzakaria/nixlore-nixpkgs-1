From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librenms: switch to php 8.4
Date: Fri, 23 May 2025 15:45:41 +0000
Message-ID: <410125.rc2104873129@nixpkgs.nixlore.dev>
In-Reply-To: <410125.patch.c0962292fb88@nixpkgs.nixlore.dev>
References: <410125@nixpkgs.nixlore.dev> <410125.patch.c0962292fb88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410125#discussion_r2104873129
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
> @@ -23,7 +23,7 @@
>  }:
>  
>  let
> -  phpPackage = php82.withExtensions ({ enabled, all }: enabled ++ [ all.memcached ]);
> +  phpPackage = php83.withExtensions ({ enabled, all }: enabled ++ [ all.memcached ]);

```suggestion
  phpPackage = php.withExtensions ({ enabled, all }: enabled ++ [ all.memcached ]);
```
