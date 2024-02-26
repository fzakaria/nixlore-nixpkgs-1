From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.cherrypy: 18.8.0 -> 18.9.0
Date: Mon, 26 Feb 2024 18:49:50 +0000
Message-ID: <291170.rc1503137029@nixpkgs.nixlore.dev>
In-Reply-To: <291170.patch.e16e8bbfe940@nixpkgs.nixlore.dev>
References: <291170@nixpkgs.nixlore.dev> <291170.patch.e16e8bbfe940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291170#discussion_r1503137029
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-services/default.nix b/pkgs/development/python-modules/pytest-services/default.nix
> @@ -1,46 +1,79 @@
> [...]
>      setuptools-scm
>      toml
>    ];
>  
> -  buildInputs = [ pytest ];
> +  buildInputs = [
> +    pytest
> +  ];

Same here
