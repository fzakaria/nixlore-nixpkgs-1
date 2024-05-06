From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-powder-toy: 97.0.352 -> 98.2.365
Date: Mon, 06 May 2024 09:34:38 +0000
Message-ID: <308815.rc1590763993@nixpkgs.nixlore.dev>
In-Reply-To: <308815.patch.c211e655ef21@nixpkgs.nixlore.dev>
References: <308815@nixpkgs.nixlore.dev> <308815.patch.c211e655ef21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308815#discussion_r1590763993
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-powder-toy/package.nix b/pkgs/by-name/th/the-powder-toy/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pname = "the-powder-toy";
> +  version = "98.2.365";
> +
> +  src = fetchFromGitHub {
> +    owner = "The-Powder-Toy";
> +    repo = "The-Powder-Toy";
> +    rev = "v${version}";
> +    sha256 = "sha256-S2aUa25EnUfX6ShW6D+wHrsTLxTcCFcZ/uLE9EWGu4Q=";

```suggestion
    rev = "refs/tags/v${version}";
    hash = "sha256-S2aUa25EnUfX6ShW6D+wHrsTLxTcCFcZ/uLE9EWGu4Q=";
```
