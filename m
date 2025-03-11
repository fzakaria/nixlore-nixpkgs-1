From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apykuma: init at 1.2.0
Date: Tue, 11 Mar 2025 19:22:55 +0000
Message-ID: <382316.rc1989987982@nixpkgs.nixlore.dev>
In-Reply-To: <382316.patch.3ea0546fbb11@nixpkgs.nixlore.dev>
References: <382316@nixpkgs.nixlore.dev> <382316.patch.3ea0546fbb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382316#discussion_r1989987982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apykuma/default.nix b/pkgs/development/python-modules/apykuma/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  dependencies = [
> +    aiohttp
> +  ];
> +

```suggestion

  # has no tests
  doCheck = false;

```
