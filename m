From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 07 Mar 2025 17:46:11 +0000
Message-ID: <372170.rc1985458262@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1982321252@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1982321252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1985458262
X-GitHub-Login: roberth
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

> free-form annotations

Haven't heard of that. Can't find anything about examples, markdown or commonmark in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
