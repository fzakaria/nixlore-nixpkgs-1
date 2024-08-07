From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.somweb: init at 1.1.0
Date: Wed, 07 Aug 2024 10:20:20 +0000
Message-ID: <332967.rc1706759464@nixpkgs.nixlore.dev>
In-Reply-To: <332967.patch.d5e5482fb4ea@nixpkgs.nixlore.dev>
References: <332967@nixpkgs.nixlore.dev> <332967.patch.d5e5482fb4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332967#discussion_r1706759464
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/somweb/default.nix b/pkgs/development/python-modules/somweb/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    aiohttp
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "somweb" ];

```suggestion
  pythonImportsCheck = [ "somweb" ];
  
  doCheck = false; # no tests
```
