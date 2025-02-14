From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: init at 0.6.0-unstable-2025-02-27
Date: Fri, 14 Feb 2025 09:01:11 +0000
Message-ID: <380503.rc1955782417@nixpkgs.nixlore.dev>
In-Reply-To: <380503.rc1948269094@nixpkgs.nixlore.dev>
References: <380503@nixpkgs.nixlore.dev> <380503.rc1948269094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380503#discussion_r1955782417
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    RUSTONIG_SYSTEM_LIBONIG = true;
> +    STEEL_HOME = "${placeholder "out"}/lib/steel";
> +  };
> +
> +  passthru.updateScript = ./update.sh;

Ended up switching to `unstableGitUpdater` as my script didn't always work correctly.
