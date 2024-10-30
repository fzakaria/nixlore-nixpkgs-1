From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sensoterra: init at 2.0.1
Date: Wed, 30 Oct 2024 15:49:45 +0000
Message-ID: <352336.rc1822913571@nixpkgs.nixlore.dev>
In-Reply-To: <352336.patch.702f6e3ce4d1@nixpkgs.nixlore.dev>
References: <352336@nixpkgs.nixlore.dev> <352336.patch.702f6e3ce4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352336#discussion_r1822913571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sensoterra/default.nix b/pkgs/development/python-modules/sensoterra/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ requests ];
> +
> +  # Module has no tests
> +  doCheck = false;

https://gitlab.com/sensoterra/public/python/-/blob/main/tests/test_customerapi.py?ref_type=heads

has one test, not sure if is usable w/o network
