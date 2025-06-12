From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mlx: 0.21.1 -> 0.26.3
Date: Thu, 12 Jun 2025 19:17:00 +0000
Message-ID: <410209.rc2143452496@nixpkgs.nixlore.dev>
In-Reply-To: <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
References: <410209@nixpkgs.nixlore.dev> <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410209#discussion_r2143452496
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -1,94 +1,164 @@
> [...]
> -    repo = "mlx";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-wxv9bA9e8VyFv/FMh63sUTTNgkXHGQJNQhLuVynczZA=";
> +  fmt = fetchFromGitHub {
> +    owner = "fmtlib";
> +    repo = "fmt";
> +    rev = "10.2.1";
> +    hash = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";

```suggestion
```

we'll replace this with `fmt_10` and get the source URL below.
