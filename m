From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 05 Mar 2025 23:17:58 +0000
Message-ID: <372170.rc1982321252@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.1f4e47626931@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.1f4e47626931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1982321252
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -0,0 +1,91 @@
> [...]
> +}
> +```
> +
> +## Portability {#modular-service-portability}
> +
> +It is possible to write service modules that are portable. This is done by either avoiding the `systemd` option tree, or by defining process-manager-specific definitions in an optional way:
> +
> +```nix

This needs some verbal annotation that this is a *service module*, because given the introduction so far it's not easy to figure out just from the `_class`. Which is why I'd argue we should use actual examples, since they support free-form annotations.
