From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Sat, 31 May 2025 04:30:28 +0000
Message-ID: <393261.rc2117235109@nixpkgs.nixlore.dev>
In-Reply-To: <393261.rc2117150581@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.rc2117150581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2117235109
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicadcliwrapper/default.nix b/pkgs/development/python-modules/kicadcliwrapper/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "kicadcliwrapper"
> +    "kicadcliwrapper.lib"
> +  ];
> +
> +  # this script is used the generated the bindings
> +  # and is intended for development.

Also it is installed to `python3.12/site-packages/kicadcliwrapper/main.py`, is this intended?
