From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Scale back maintainership on various packages
Date: Wed, 24 Jan 2024 01:02:18 +0000
Message-ID: <278808.rc1464173928@nixpkgs.nixlore.dev>
In-Reply-To: <278808.patch.1144b60f2cc5@nixpkgs.nixlore.dev>
References: <278808@nixpkgs.nixlore.dev> <278808.patch.1144b60f2cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278808#discussion_r1464173928
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -363,6 +365,7 @@ mapAliases ({
>    pytestrunner = pytest-runner; # added 2021-01-04
>    python-forecastio = throw "python-forecastio has been removed, as the Dark Sky service was shut down."; # added 2023-04-05
>    python-igraph = igraph; # added 2021-11-11
> +  python-openzwave-mqtt = throw "python-openzwave was removed, as it was packaged as a dependency of home-assistant, which it is no longer."; # added 2024-01-05

```suggestion
  python-openzwave-mqtt = throw "python-openzwave-mqtt was removed, as it was packaged as a dependency of home-assistant, which it is no longer."; # added 2024-01-05
```
