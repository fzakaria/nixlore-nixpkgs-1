From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deltalake: init at 0.18.1
Date: Tue, 18 Jun 2024 15:42:17 +0000
Message-ID: <320485.rc1644681126@nixpkgs.nixlore.dev>
In-Reply-To: <320485.rc1644626157@nixpkgs.nixlore.dev>
References: <320485@nixpkgs.nixlore.dev> <320485.rc1644626157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320485#discussion_r1644681126
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    # No Cargo.lock file in source
> +    ln -s ${./Cargo.lock} Cargo.lock
> + '';
> +
> + cargoDeps = rustPlatform.importCargoLock {

Thanks :-)
