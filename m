From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Thu, 29 Aug 2024 08:08:22 +0000
Message-ID: <337542.rc1735763908@nixpkgs.nixlore.dev>
In-Reply-To: <337542.patch.472414727c9a@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.patch.472414727c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1735763908
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-z0qHRRoPHLdpEaqX9DL0V54fVkovDITOSIxzpzkBtsE=";
> +  };
> +
> +  # do not run tests
> +  doCheck = false;

Upstream repo seem to contain [tests](https://github.com/mlodewijck/pyunormalize/tree/master/pyunormalize/test).

Please add `pythonImportsCheck`.
