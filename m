From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: build defaultentry not bootstrap
Date: Tue, 05 Nov 2024 05:48:56 +0000
Message-ID: <353753.rc1828761318@nixpkgs.nixlore.dev>
In-Reply-To: <353753@nixpkgs.nixlore.dev>
References: <353753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353753#discussion_r1828761318
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/Makefile.nixpkgs b/pkgs/development/compilers/ocaml/Makefile.nixpkgs
> @@ -12,5 +12,5 @@ nixpkgs_world:
>  
>  nixpkgs_world_bootstrap_world_opt:
>  	$(MAKE) world
> -	$(MAKE) bootstrap
> +	$(MAKE) defaultentry
>  	$(MAKE) world.opt

```suggestion
```
