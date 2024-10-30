From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.nicegui: init at 2.5.0
Date: Wed, 30 Oct 2024 04:25:27 +0000
Message-ID: <352189.rc1821851521@nixpkgs.nixlore.dev>
In-Reply-To: <352189.patch.ded2850bd236@nixpkgs.nixlore.dev>
References: <352189@nixpkgs.nixlore.dev> <352189.patch.ded2850bd236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352189#discussion_r1821851521
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-selenium/default.nix b/pkgs/development/python-modules/pytest-selenium/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  build-system = [
> +    hatch-vcs
> +    hatchling
> +  ];
> +
> +  builInput = [ pytest ];

```suggestion
  buildInput = [ pytest ];
```
typo
