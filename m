From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.40
Date: Fri, 17 May 2024 16:35:54 +0000
Message-ID: <311340.rc1605286602@nixpkgs.nixlore.dev>
In-Reply-To: <311340.patch.61d1d59c32e6@nixpkgs.nixlore.dev>
References: <311340@nixpkgs.nixlore.dev> <311340.patch.61d1d59c32e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311340#discussion_r1605286602
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [
> +    poetry-core
> +    pythonRelaxDepsHook
> +    setuptools
> +    docopt
> +  ];

```suggestion
    nose
  ];
```
