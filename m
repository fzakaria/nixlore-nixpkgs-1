From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urlmatch: init at 1.0.0
Date: Sat, 01 Mar 2025 20:21:03 +0000
Message-ID: <384439.rc1976485605@nixpkgs.nixlore.dev>
In-Reply-To: <384439.patch.3ff12aaaaf8d@nixpkgs.nixlore.dev>
References: <384439@nixpkgs.nixlore.dev> <384439.patch.3ff12aaaaf8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384439#discussion_r1976485605
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urlmatch/default.nix b/pkgs/development/python-modules/urlmatch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "urlmatch" ];
> +

Please, add `pytestCheckHook` to run the tests.
