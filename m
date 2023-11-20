From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.imageio: 2.32.0 -> 2.33.0
Date: Mon, 20 Nov 2023 15:10:24 +0000
Message-ID: <268651.rc1399343366@nixpkgs.nixlore.dev>
In-Reply-To: <268651.rc1399303492@nixpkgs.nixlore.dev>
References: <268651@nixpkgs.nixlore.dev> <268651.rc1399303492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268651#discussion_r1399343366
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -32,24 +31,19 @@
> [...]
> -    inherit pname version;
> -    hash = "sha256-5CWtNsYFMI2eptk+2nsJh5JgWbi4YiDhQqWZp5dRKN0=";
> +  src = fetchFromGitHub {
> +    owner = "imageio";
> +    repo = "imageio";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-WoCycrJxo0vyV9LiWnEag1wbld3EJWu8mks8TnYt2+A=";
>    };

Actually, no, there was no particular reason.
But I know that we tend to prefer relying on the GH repo than Pypi.
