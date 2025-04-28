From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] opensmtpd-extras: drop in favor of standalone filters
Date: Mon, 28 Apr 2025 11:27:46 +0000
Message-ID: <376913.rc2063467177@nixpkgs.nixlore.dev>
In-Reply-To: <376913.rc2063350250@nixpkgs.nixlore.dev>
References: <376913@nixpkgs.nixlore.dev> <376913.rc2063350250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376913#discussion_r2063467177
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd-table-postgres/package.nix b/pkgs/by-name/op/opensmtpd-table-postgres/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-CGtqCQnsUvgsBIJOVXphkisp3Iij+oW88w7Y1njusx8=";
> +  };
> +
> +  strictDeps = true;
> +
> +  buildInputs = [
> +    postgresql
> +  ];

@wolfgangwalther Ah, you're right, this does work. Changed accordingly, thanks!
