From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support ista_ecotrend component
Date: Fri, 12 Jul 2024 11:12:50 +0000
Message-ID: <326492.rc1675698670@nixpkgs.nixlore.dev>
In-Reply-To: <326492.r2174477569@nixpkgs.nixlore.dev>
References: <326492@nixpkgs.nixlore.dev> <326492.r2174477569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326492#discussion_r1675698670
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-dataset/default.nix b/pkgs/development/python-modules/pytest-dataset/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  dependencies = [
> +    pytest
> +    pyjson
> +    pyaml
> +  ];
> +
> +  pythonImportsCheck = [ "pytest_dataset" ];

```suggestion
  ];

  doCheck = false; # no tests

  pythonImportsCheck = [ "pytest_dataset" ];
```
