From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: Add missing passed-through options to man page and completion
Date: Tue, 30 Apr 2024 03:16:36 +0000
Message-ID: <305639.rc1584075357@nixpkgs.nixlore.dev>
In-Reply-To: <305639.rc1584074946@nixpkgs.nixlore.dev>
References: <305639@nixpkgs.nixlore.dev> <305639.rc1584074946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305639#discussion_r1584075357
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
> @@ -71,7 +72,14 @@ _nixos-rebuild() {
> [...]
> +    --quiet
> +    --print-build-logs -L
> +    --no-build-output -Q
> +    --fallback
> +    --refresh
> +    --repair
>      -I # NIX_PATH
> +    --offline # --no-net not suggested, deprecated

Hm? I don't understand.

`--no-net` is a now deprecated `nix` argument. So I'm not adding it to the bash completion. Does that help?
