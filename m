From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gotify: init at 0.6.0
Date: Sun, 16 Feb 2025 20:33:43 +0000
Message-ID: <382608.rc1957408511@nixpkgs.nixlore.dev>
In-Reply-To: <382608.rc1957381874@nixpkgs.nixlore.dev>
References: <382608@nixpkgs.nixlore.dev> <382608.rc1957381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382608#discussion_r1957408511
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "gotify";
> +  version = "0.6.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-R73AMyFDzVwlHihP+kh0Z0KcYkodQK77ATd09vTdS30=";
> +  };

> Disable that test specifically. Networking doesn't work in nix sandbox.

The problem is that every test uses localhost networking, so I'll have to disable tests entirely.
