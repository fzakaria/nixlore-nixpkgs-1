From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: Make it more intuitive to disable mlimgloader
Date: Mon, 03 Jun 2024 20:43:22 +0000
Message-ID: <316949.rc1625028373@nixpkgs.nixlore.dev>
In-Reply-To: <316949.rc1624972835@nixpkgs.nixlore.dev>
References: <316949@nixpkgs.nixlore.dev> <316949.rc1624972835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316949#discussion_r1625028373
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -107,6 +107,18 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
> +      url = "https://github.com/arakiken/mlterm/commit/b09bdd678d4e1e61928f12369f25339346bf0d1b.patch";
> +      excludes = [ "ChangeLog" ];
> +      hash = "sha256-1Br8MZ4oSyKIgs39U8YAtslN5j6NJMBUAJSM7nYRP0U=";
> +    })
> +  ];
> +  postConfigure = ''
> +    exit 1
> +  '';

Thanks!
