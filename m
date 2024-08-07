From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mdformat-wikilink: init at 0.2.0
Date: Wed, 07 Aug 2024 04:49:17 +0000
Message-ID: <331006.rc1706375817@nixpkgs.nixlore.dev>
In-Reply-To: <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
References: <331006@nixpkgs.nixlore.dev> <331006.patch.0034d8f39325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331006#discussion_r1706375817
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-wikilink/default.nix b/pkgs/development/python-modules/mdformat-wikilink/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "mdformat-wikilink";
> +    rev = "v${version}";
> +    hash = "sha256-KOPh9iZfb3GCvslQeYBgqNaOyqtWi2llkaiWE7nmcJo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    pytest-cov

```suggestion
```
`pytest-cov` is a pytest-plugin for tests, so we don't need it in `nativeBuildInputs`.
Also, we don't want to measure coverage because we test for packaging correctness.
