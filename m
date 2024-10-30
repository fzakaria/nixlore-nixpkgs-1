From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pydeako: init at 0.5.4
Date: Wed, 30 Oct 2024 14:27:22 +0000
Message-ID: <352322.rc1822756923@nixpkgs.nixlore.dev>
In-Reply-To: <352322.patch.4c4a2d38a145@nixpkgs.nixlore.dev>
References: <352322@nixpkgs.nixlore.dev> <352322.patch.4c4a2d38a145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352322#discussion_r1822756923
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeako/default.nix b/pkgs/development/python-modules/pydeako/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ zeroconf ];
> +
> +  # Module has no tests
> +  doCheck = false;

https://github.com/DeakoLights/pydeako/blob/main/pydeako/deako/test_deako.py

has quite a number of tests
