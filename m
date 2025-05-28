From: "IsotoxalDev" <IsotoxalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trelby: init at 2.4.15
Date: Wed, 28 May 2025 06:01:03 +0000
Message-ID: <411523.rc2110996584@nixpkgs.nixlore.dev>
In-Reply-To: <411523.rc2110575647@nixpkgs.nixlore.dev>
References: <411523@nixpkgs.nixlore.dev> <411523.rc2110575647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411523#discussion_r2110996584
X-GitHub-Login: IsotoxalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trelby/package.nix b/pkgs/by-name/tr/trelby/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "trelby";
> +  version = "2.4.15";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-1yDTtXaFrYZ6r6cjAoTtKSHvTTyIh8O+Iumv/L1D7IU=";
> +  };

It was giving me an error saying setup.py not found.. but somehow right now doing the fetchFromGithub is working. Thanks
