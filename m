From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support ista_ecotrend component
Date: Fri, 12 Jul 2024 11:09:48 +0000
Message-ID: <326492.rc1675695680@nixpkgs.nixlore.dev>
In-Reply-To: <326492.r2174477569@nixpkgs.nixlore.dev>
References: <326492@nixpkgs.nixlore.dev> <326492.r2174477569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326492#discussion_r1675695680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjson/default.nix b/pkgs/development/python-modules/pyjson/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "sha256-KF03x5O8hJICdd2RNMmTCEVl19tcVSR4fYta3Sue9e8=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "pyjson" ];

```suggestion
  ];

  doCheck = false; # no tests

  pythonImportsCheck = [ "pyjson" ];
```
