From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppitertools: init at 2.1
Date: Mon, 22 Apr 2024 19:57:10 +0000
Message-ID: <306071.rc1575292775@nixpkgs.nixlore.dev>
In-Reply-To: <306071.patch.7117b64e4407@nixpkgs.nixlore.dev>
References: <306071@nixpkgs.nixlore.dev> <306071.patch.7117b64e4407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306071#discussion_r1575292775
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppitertools/package.nix b/pkgs/by-name/cp/cppitertools/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  pname = "cppitertools";
> +  version = "2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ryanhaining";
> +    repo = "cppitertools";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-mii4xjxF1YC3H/TuO/o4cEz8bx2ko6U0eufqNVw5LNA=";

```suggestion
    hash = "sha256-mii4xjxF1YC3H/TuO/o4cEz8bx2ko6U0eufqNVw5LNA=";
```
