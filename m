From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eb-garamond: add TTF and WOFF
Date: Mon, 20 Jan 2025 12:29:09 +0000
Message-ID: <375307.rc1922330420@nixpkgs.nixlore.dev>
In-Reply-To: <375307.patch.e031d66483bb@nixpkgs.nixlore.dev>
References: <375307@nixpkgs.nixlore.dev> <375307.patch.e031d66483bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375307#discussion_r1922330420
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
> @@ -1,23 +1,31 @@
> [...]
> -  src = fetchzip {
> -    url = "https://bitbucket.org/georgd/eb-garamond/downloads/EBGaramond-${version}.zip";
> -    hash = "sha256-P2VCLcqcMBBoTDJyRLP9vlHI+jE0EqPjPziN2MJbgEg=";
> +  src = fetchFromGitHub {
> +    owner = "georgd";
> +    repo = "EB-Garamond";
> +    rev = "d04d0f9da";
> +    sha256 = "sha256-3eByiJ0gVpKXtKP8AH0P9G5vTbdvkmnfD4Dn2JQ7K54=";

```suggestion
    hash = "sha256-3eByiJ0gVpKXtKP8AH0P9G5vTbdvkmnfD4Dn2JQ7K54=";
```
