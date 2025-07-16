From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml2nix-py: init at 1.0.0
Date: Wed, 16 Jul 2025 06:02:35 +0000
Message-ID: <425515.rc2209329058@nixpkgs.nixlore.dev>
In-Reply-To: <425515.patch.296b2f31f9ae@nixpkgs.nixlore.dev>
References: <425515@nixpkgs.nixlore.dev> <425515.patch.296b2f31f9ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425515#discussion_r2209329058
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml2nix-py/package.nix b/pkgs/by-name/to/toml2nix-py/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "erooke";
> +    repo = "toml2nix";
> +    rev = "v${version}";
> +    sha256 = "sha256-9v5oyVcfaZ8l+YrPQSKJezIZJ/uF9Mew9hocm3nggVI=";

```suggestion
    hash = "sha256-9v5oyVcfaZ8l+YrPQSKJezIZJ/uF9Mew9hocm3nggVI=";
```
