From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Document all supported builder flags in manpage
Date: Tue, 04 Jun 2024 03:43:32 +0000
Message-ID: <316301.rc1625301192@nixpkgs.nixlore.dev>
In-Reply-To: <316301.patch.2ac24498410d@nixpkgs.nixlore.dev>
References: <316301@nixpkgs.nixlore.dev> <316301.patch.2ac24498410d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316301#discussion_r1625301192
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
> @@ -390,18 +401,34 @@ even if the current NixOS systems uses flakes.
>  .Pp
>  In addition,
>  .Nm
> -accepts various Nix-related flags, including
> +accepts following builder flags:

Aren’t most of these *Nix* flags and not specific to the `nixos-rebuild`? I understand documenting commonly used flags, but I fear that this adds to much noise to the documentation and will quickly get out of sync (e.g. it already is, nixos-rebuild also accepts flake lock file flags like `--no-update-lock-file` that are not listed here).
