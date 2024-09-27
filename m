From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 09:53:32 +0000
Message-ID: <338374.rc1778352722@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.e518994052ab@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.e518994052ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778352722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-browsed/package.nix b/pkgs/by-name/cu/cups-browsed/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    rev = version;
> +    hash = "sha256-ltGn9hm9BNiOPHJgFkg02iAEwrMR1YMzrkmfvfSZA7Y=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +  ];

```suggestion
  ];

```
