From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minidlna: add package option
Date: Tue, 01 Oct 2024 20:46:27 +0000
Message-ID: <345770.rc1783513522@nixpkgs.nixlore.dev>
In-Reply-To: <345770.patch.5970720f1cad@nixpkgs.nixlore.dev>
References: <345770@nixpkgs.nixlore.dev> <345770.patch.5970720f1cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345770#discussion_r1783513522
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -21,6 +21,8 @@ in
>      '';
>    };
>  
> +  options.package = lib.mkPackageOption pkgs "minidlna" { };

First time I've seen the options split up like this in a while :grin: 

```suggestion
  options.services.minidlna.package = lib.mkPackageOption pkgs "minidlna" { };
```
