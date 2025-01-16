From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Thu, 16 Jan 2025 14:15:23 +0000
Message-ID: <361155.rc1918633438@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1918633438
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-oGSNCq+8luWRmNXBfprK1+tTGr6lEDXQjOgGDcrXCdY=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +

Please make sure the tests are run.
