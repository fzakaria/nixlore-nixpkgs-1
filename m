From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 15:22:36 +0000
Message-ID: <311836.rc1601845890@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601845890
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +      COMPONENT_PATH = attrs.path or null;
> +
> +      strictDeps = true;
> +
> +      meta = with lib; {
> +        maintainers = with maintainers; [ ericson2314 ];
> +        platforms = platforms.unix;

> OpenBSD doesn't have any tools/compat or similar way to build its programs with host platform != OpenBSD.

In that case, why are we aren't we defaulting this to OpenBSD?
