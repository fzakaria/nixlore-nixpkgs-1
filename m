From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopensprinkler: init at 0.7.15, home-assistant-custom-components.hass-opensprinkler: init at 1.5.1
Date: Thu, 10 Jul 2025 15:17:29 +0000
Message-ID: <423969.rc2198038878@nixpkgs.nixlore.dev>
In-Reply-To: <423969.rc2197522775@nixpkgs.nixlore.dev>
References: <423969@nixpkgs.nixlore.dev> <423969.rc2197522775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423969#discussion_r2198038878
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "pyopensprinkler";
> +  version = "0.7.15";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-NiRWZpujClVvnICH9m5xh9meOGALnK76b0gJssRZkRA=";
> +  };

Ha! I would not have even thought to check this, thanks. I will watch out for missing tests in the future.

For my edification: what made you even *think* to check this? Is it common for sdists to be missing tests? My understanding of sdists is that they totally *could* include tests.
