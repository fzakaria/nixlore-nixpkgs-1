From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urlmatch: init at 1.0.0
Date: Sun, 02 Mar 2025 00:38:00 +0000
Message-ID: <384439.rc1976515275@nixpkgs.nixlore.dev>
In-Reply-To: <384439.rc1976485605@nixpkgs.nixlore.dev>
References: <384439@nixpkgs.nixlore.dev> <384439.rc1976485605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384439#discussion_r1976515275
X-GitHub-Login: ethancedwards8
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

It is the only test. I tried adding to disabled test paths but then it failed because no tests are ran lol
