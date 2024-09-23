From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.confusable-homoglyphs: init at 3.3.1
Date: Mon, 23 Sep 2024 04:52:50 +0000
Message-ID: <343821.rc1770769613@nixpkgs.nixlore.dev>
In-Reply-To: <343821.patch.471b57a2549f@nixpkgs.nixlore.dev>
References: <343821@nixpkgs.nixlore.dev> <343821.patch.471b57a2549f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343821#discussion_r1770769613
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confusable-homoglyphs/default.nix b/pkgs/development/python-modules/confusable-homoglyphs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pname = kebabToSnake pname;
> +    hash = "sha256-uZUAHJsuG0zqDPXzhAp8eRiKjLutBT1pNXK9jBwexGA=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];

```suggestion
  build-system = [ setuptools ];
```
`wheel` is not needed for build-system.
