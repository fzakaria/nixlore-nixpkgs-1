From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-latex-environment: init at 1.1.6.4
Date: Sat, 13 Jul 2024 00:16:32 +0000
Message-ID: <326672.rc1676571170@nixpkgs.nixlore.dev>
In-Reply-To: <326672.patch.e73ced37f5af@nixpkgs.nixlore.dev>
References: <326672@nixpkgs.nixlore.dev> <326672.patch.e73ced37f5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326672#discussion_r1676571170
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-latex-environment/default.nix b/pkgs/development/python-modules/pandoc-latex-environment/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "chdemko";
> +    repo = "pandoc-latex-environment";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-DLuLFCKP5ip3duHlGAZnFip7GCDzWK91bka3DrknQSA=";
> +  };
> +
> +  build-system = [ poetry-core poetry-dynamic-versioning ];
> +  dependencies = [ panflute nemosis ];

```suggestion
  dependencies = [ panflute ];
```
unused
https://github.com/chdemko/pandoc-latex-environment/blob/a119d4c630460de5685bc17913ea5b07c6de0e11/pyproject.toml#L41-L43
