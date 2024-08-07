From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Wed, 07 Aug 2024 04:51:03 +0000
Message-ID: <331006.rc1706377084@nixpkgs.nixlore.dev>
In-Reply-To: <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1706377084
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    pytest-cov
> +  ];
> +
> +  propagatedBuildInputs = [ mdformat ];

```suggestion
  dependencies = [
    markdown-it-py
    mdformat
  ];
```
https://github.com/tmr232/mdformat-wikilink/blob/257c712c705fc263cb6afaf1238a4e16f098628b/pyproject.toml#L10-L13
