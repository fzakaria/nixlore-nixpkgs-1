From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support ista_ecotrend component
Date: Fri, 12 Jul 2024 11:10:20 +0000
Message-ID: <326492.rc1675696204@nixpkgs.nixlore.dev>
In-Reply-To: <326492.patch.5c1ee085cd75@nixpkgs.nixlore.dev>
References: <326492@nixpkgs.nixlore.dev> <326492.patch.5c1ee085cd75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326492#discussion_r1675696204
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyecotrend-ista/default.nix b/pkgs/development/python-modules/pyecotrend-ista/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  disabled = pythonOlder "3.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "Ludy87";
> +    repo = "pyecotrend-ista";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-NAJ3/37dlwOiP1cilxfADUcuUt1VKF+eo/3JKgSUo3M=";

```suggestion
    hash = "sha256-NAJ3/37dlwOiP1cilxfADUcuUt1VKF+eo/3JKgSUo3M=";
```
