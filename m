From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirpstack: init at 4.10.2
Date: Wed, 15 Jan 2025 16:13:12 +0000
Message-ID: <358582.rc1916949850@nixpkgs.nixlore.dev>
In-Reply-To: <358582.patch.eb80e1822649@nixpkgs.nixlore.dev>
References: <358582@nixpkgs.nixlore.dev> <358582.patch.eb80e1822649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358582#discussion_r1916949850
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack/package.nix b/pkgs/by-name/ch/chirpstack/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +  fetchFromGitHub,
> +  nixosTests,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  fetchYarnDeps,
> +  rustPlatform,
> +  nix-update-script,
> +  pnpm,

Most likely you need to change `pnpm` to `pnpm_9`. Since #371832, it points to `pnpm_10` instead of `pnpm_9`.
