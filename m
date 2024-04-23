From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mathemagix: init at 11126
Date: Tue, 23 Apr 2024 15:34:44 +0000
Message-ID: <305952.rc1576472943@nixpkgs.nixlore.dev>
In-Reply-To: <305952.patch.647738b3277a@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev> <305952.patch.647738b3277a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952#discussion_r1576472943
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    mpfr
> +  ];
> +
> +  preConfigure = ''
> +    export HOME="$PWD"
> +  '';
> +
> +  configureFlags = [ "--prefix=${placeholder "out"}" ];

Already the default? See https://nixos.org/manual/nixpkgs/unstable/#variables-controlling-the-configure-phase
