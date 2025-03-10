From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 10 Mar 2025 22:41:33 +0000
Message-ID: <372170.rc1988117372@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1982321252@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1982321252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1988117372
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

https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#admonitions

By annotation I mean simply freeform text contained in the example block. And again, that examples are rendered collapsed by default is simply a misfeature and I've seen it in different places on the web recently, no clue why people would by default ignore the most important parts of documentation.
