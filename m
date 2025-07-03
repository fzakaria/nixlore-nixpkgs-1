From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sideband: init at 1.6.1
Date: Thu, 03 Jul 2025 02:07:17 +0000
Message-ID: <421656.rc2181394585@nixpkgs.nixlore.dev>
In-Reply-To: <421656.patch.c4cde9658047@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev> <421656.patch.c4cde9658047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656#discussion_r2181394585
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    numpy_1
> +    rns
> +    lxmf
> +    (soundcard.override { numpy = numpy_1; })
> +  ];
> +
> +  meta = {
> +    description = "A simple and flexible real-time streaming format and delivery protocol for Reticulum";

I'm not presently sure I want to commit to maintaining this, but maybe @GaetanLepage would like to?
