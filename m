From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sat, 20 Apr 2024 18:03:55 +0000
Message-ID: <296461.rc1573358069@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.b94894662332@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.b94894662332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1573358069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "The python library for the fast Cross-Platform Package Manager";
> +    homepage = "https://github.com/mamba-org/mamba";
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.ericthemagician ];
> +    platforms = lib.platforms.all;

```suggestion
```
nixpkgs has not really python support outside of the default linux + darwin, so we might as well ommit it like in many other packages.
