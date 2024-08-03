From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nifty8: init at 8.5.2
Date: Sat, 03 Aug 2024 00:50:38 +0000
Message-ID: <331151.rc1702421976@nixpkgs.nixlore.dev>
In-Reply-To: <331151.patch.211edf1c0770@nixpkgs.nixlore.dev>
References: <331151@nixpkgs.nixlore.dev> <331151.patch.211edf1c0770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331151#discussion_r1702421976
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  src = fetchFromGitLab {
> +    domain = "gitlab.mpcdf.mpg.de";
> +    owner = "ift";
> +    repo = "nifty";
> +    rev = "v${version}";
> +    hash = "sha256-EWsJX+iqKOhQXEWlQfYUiPYqyfOfrwLtbI+DVn7vCQI=";
> +  };
> +  build-system = [ setuptools ];

nit
```suggestion
  };

  build-system = [ setuptools ];
```
