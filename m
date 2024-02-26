From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.cherrypy: 18.8.0 -> 18.9.0
Date: Mon, 26 Feb 2024 18:48:47 +0000
Message-ID: <291170.rc1503135636@nixpkgs.nixlore.dev>
In-Reply-To: <291170.patch.e16e8bbfe940@nixpkgs.nixlore.dev>
References: <291170@nixpkgs.nixlore.dev> <291170.patch.e16e8bbfe940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291170#discussion_r1503135636
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
> @@ -115,17 +129,26 @@ buildPythonPackage rec {
> [...]
> +      python-memcached
> +    ];
> +    routes_dispatcher = [
> +      routes
> +    ];
> +    ssl = [
> +      pyopenssl
> +    ];

Let's keep the diff small.
