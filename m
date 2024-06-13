From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.natural: init at 0.2.0
Date: Thu, 13 Jun 2024 08:52:26 +0000
Message-ID: <318827.rc1637841619@nixpkgs.nixlore.dev>
In-Reply-To: <318827.patch.b2d959d25b46@nixpkgs.nixlore.dev>
References: <318827@nixpkgs.nixlore.dev> <318827.patch.b2d959d25b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318827#discussion_r1637841619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natural/default.nix b/pkgs/development/python-modules/natural/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  src = fetchFromGitHub {
> +    owner = "tehmaze";
> +    repo = "natural";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-DERFKDGVUPcjYAxiTYWgWkPp+Myd/9CNytQWgRya570=";
> +  };

```suggestion

  src = fetchFromGitHub {
    owner = "tehmaze";
    repo = "natural";
    rev = "refs/tags/${version}";
    hash = "sha256-DERFKDGVUPcjYAxiTYWgWkPp+Myd/9CNytQWgRya570=";
  };

  build-system = [ setuptools ];
```
