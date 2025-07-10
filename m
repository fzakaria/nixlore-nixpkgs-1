From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopensprinkler: init at 0.7.15, home-assistant-custom-components.hass-opensprinkler: init at 1.5.1
Date: Thu, 10 Jul 2025 17:44:16 +0000
Message-ID: <423969.rc2198326774@nixpkgs.nixlore.dev>
In-Reply-To: <423969.rc2197525458@nixpkgs.nixlore.dev>
References: <423969@nixpkgs.nixlore.dev> <423969.rc2197525458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423969#discussion_r2198326774
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    aiohttp
> +    backoff
> +  ];
> +
> +  pythonImportsCheck = [ "pyopensprinkler" ];

Please see my analysis above about the lack of unittests for this project: https://github.com/NixOS/nixpkgs/pull/423969#discussion_r2198325228
