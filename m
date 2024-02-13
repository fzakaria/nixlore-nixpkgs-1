From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.linear-garage-door: init at 0.2.9
Date: Tue, 13 Feb 2024 15:03:52 +0000
Message-ID: <288329.rc1488029823@nixpkgs.nixlore.dev>
In-Reply-To: <288329.rc1486733450@nixpkgs.nixlore.dev>
References: <288329@nixpkgs.nixlore.dev> <288329.rc1486733450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288329#discussion_r1488029823
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linear-garage-door/default.nix b/pkgs/development/python-modules/linear-garage-door/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +    dnspython
> +    tenacity
> +  ];
> +
> +  # Module doesn't have tests

As the boilerplate is there, I guess that with one of the next releases there will be tests.
