From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 02:18:00 +0000
Message-ID: <392060.rc2008993312@nixpkgs.nixlore.dev>
In-Reply-To: <392060.rc2008989075@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev> <392060.rc2008989075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#discussion_r2008993312
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "aiosonos"
> +    "aiosonos.api"
> +  ];
> +
> +  meta = with lib; {

Cool, so this is an instance of https://github.com/NixOS/nixpkgs/issues/387072.

FWIW: I doubt removing `with lib` from meta attributes will make a meaningful dent in evaluation performance.
