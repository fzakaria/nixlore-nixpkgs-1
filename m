From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: init at 1.14.2
Date: Sat, 22 Mar 2025 21:59:31 +0000
Message-ID: <391924.rc2008954906@nixpkgs.nixlore.dev>
In-Reply-To: <391924.patch.201020854719@nixpkgs.nixlore.dev>
References: <391924@nixpkgs.nixlore.dev> <391924.patch.201020854719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391924#discussion_r2008954906
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "-extldflags=-static"
> +    ];
> +
> +  preCheck = ''
> +    export DONT_USE_NETWORK=1
> +  '';
> +

`versionCheckHook`?
