From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Mon, 30 Oct 2023 11:58:44 +0000
Message-ID: <264331.rc1376084568@nixpkgs.nixlore.dev>
In-Reply-To: <264331.rc1376044391@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.rc1376044391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1376084568
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,325 @@
> [...]
> +    package = mkPackageOption pkgs "guix" {
> +      extraDescription = ''
> +        It should contain {command}`guix-daemon` and {command}`guix` executable.
> +      '';
> +    };
> +
> +    storeDir = mkOption {
> +      type = types.str;

For clarity, this also applies to `stateDir` option, right?
