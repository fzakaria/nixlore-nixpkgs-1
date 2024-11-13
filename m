From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pgraph-python: init at 0.6.2
Date: Wed, 13 Nov 2024 12:12:18 +0000
Message-ID: <321909.rc1840152156@nixpkgs.nixlore.dev>
In-Reply-To: <321909.patch.41a7b510e078@nixpkgs.nixlore.dev>
References: <321909@nixpkgs.nixlore.dev> <321909.patch.41a7b510e078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321909#discussion_r1840152156
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgraph-python/default.nix b/pkgs/development/python-modules/pgraph-python/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  passthru.optional-dependencies = {
> +    dev = [
> +      pytest
> +      pytest-cov
> +    ];
> +  };

```suggestion
```
