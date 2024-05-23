From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.weatherflow4py: init at 0.2.20
Date: Thu, 23 May 2024 12:00:49 +0000
Message-ID: <294274.rc1611570761@nixpkgs.nixlore.dev>
In-Reply-To: <294274.patch.477f540b11da@nixpkgs.nixlore.dev>
References: <294274@nixpkgs.nixlore.dev> <294274.patch.477f540b11da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294274#discussion_r1611570761
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weatherflow4py/default.nix b/pkgs/development/python-modules/weatherflow4py/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jeeftor";
> +    repo = "weatherflow4py";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-kkNGhFhciOfhrbjxLM01YC2IRmkdKEbk4EUyDJZJuxU=";
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
