From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] upsies: init at 2025.04.21
Date: Fri, 16 May 2025 19:42:00 +0000
Message-ID: <407500.rc2093590263@nixpkgs.nixlore.dev>
In-Reply-To: <407500.patch.8f42d2676f04@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev> <407500.patch.8f42d2676f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500#discussion_r2093590263
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    # `utils.is_running_in_development_environment` expects it in tests
> +    export VIRTUAL_ENV=1
> +  '';
> +
> +  # Taken from `docker/alpine/Dockerfile`

Nit: this should be next to `runtimeDeps`.
