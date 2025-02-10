From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylibrespot-java: init at 0.1.1
Date: Mon, 10 Feb 2025 19:36:09 +0000
Message-ID: <380791.rc1949768636@nixpkgs.nixlore.dev>
In-Reply-To: <380791.patch.bfa83fd383c8@nixpkgs.nixlore.dev>
References: <380791@nixpkgs.nixlore.dev> <380791.patch.bfa83fd383c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380791#discussion_r1949768636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibrespot-java/default.nix b/pkgs/development/python-modules/pylibrespot-java/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "uvjustin";
> +    repo = "pylibrespot-java";
> +    tag = "v${version}";
> +    hash = "sha256-aPmyYsO8yBrlPEQXOGNjZvuO8QZr13SOH09gqjW4WPA=";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];

```suggestion
  build-system = [ ];

  dependencies = [ aiohttp ];
```
you probably need to add setuptools to build-system
