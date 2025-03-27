From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-github: add nix to dependencies
Date: Thu, 27 Mar 2025 22:17:33 +0000
Message-ID: <393781.rc2017666670@nixpkgs.nixlore.dev>
In-Reply-To: <393781.patch.09c539a75c13@nixpkgs.nixlore.dev>
References: <393781@nixpkgs.nixlore.dev> <393781.patch.09c539a75c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393781#discussion_r2017666670
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
> @@ -30,6 +31,8 @@ buildPythonPackage rec {
>      hash = "sha256-eQd/MNlnuzXzgFzvwUMchvHoIvkIrbpGKV7iknO14Cc=";
>    };
>  
> +  propagatedBuildInputs = [ nix ];

Shouldn't it be 

```suggestion
  dependencies = [ nix ];
```

?
