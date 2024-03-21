From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.kornia: 0.7.1 -> 0.7.2
Date: Thu, 21 Mar 2024 23:34:28 +0000
Message-ID: <297876.rc1534851156@nixpkgs.nixlore.dev>
In-Reply-To: <297876.patch.a3d4328fb771@nixpkgs.nixlore.dev>
References: <297876@nixpkgs.nixlore.dev> <297876.patch.a3d4328fb771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297876#discussion_r1534851156
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kornia-rs/default.nix b/pkgs/development/python-modules/kornia-rs/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kornia";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-7toCMaHzFAzm6gThVLBxKLgQVgFJatdJseDlfdeS8RE=";
> +  };
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
Please move this below `version`.
