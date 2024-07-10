From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.craft-providers: 1.24.0 -> 1.24.1
Date: Wed, 10 Jul 2024 14:44:54 +0000
Message-ID: <325601.rc1672428457@nixpkgs.nixlore.dev>
In-Reply-To: <325601.rc1672350744@nixpkgs.nixlore.dev>
References: <325601@nixpkgs.nixlore.dev> <325601.rc1672350744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325601#discussion_r1672428457
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring_24/default.nix b/pkgs/development/python-modules/keyring_24/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    hash = "sha256-wzJ7b/r8DovvvbWXys20ko/+XBIS92RfGG5tmVeomNs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    setuptools-scm
> +    shtab
> +  ];

Done!
