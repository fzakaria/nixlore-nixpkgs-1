From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Mon, 05 Aug 2024 14:21:37 +0000
Message-ID: <286496.rc1704200362@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.182598702309@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.182598702309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1704200362
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdiff/default.nix b/pkgs/development/python-modules/pdiff/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [ colorama ];

```suggestion
  dependencies = [ colorama ];
```
