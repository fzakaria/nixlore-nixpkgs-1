From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urlmatch: init at 1.0.0
Date: Sun, 02 Mar 2025 00:11:11 +0000
Message-ID: <384439.rc1976512584@nixpkgs.nixlore.dev>
In-Reply-To: <384439.rc1976485605@nixpkgs.nixlore.dev>
References: <384439@nixpkgs.nixlore.dev> <384439.rc1976485605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384439#discussion_r1976512584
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

Hmm annoying. Is this the only test?
Can you try adding `tests/urlmatch_test.py` to `disabledTestPaths`?
