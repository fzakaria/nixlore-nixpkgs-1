From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/forgejo: changelog and migration instructions
Date: Sun, 26 Nov 2023 20:47:30 +0000
Message-ID: <267248.rc1405474732@nixpkgs.nixlore.dev>
In-Reply-To: <267248.rc1405353669@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev> <267248.rc1405353669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248#discussion_r1405474732
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
> @@ -0,0 +1,79 @@
> [...]
> +**DO** report them to the `services.forgejo` module maintainers instead.
> +:::
> +
> +## Migration from Gitea {#module-forgejo-migration-gitea}
> +
> +::: {.note}
> +Migrating is, while not strictly necessary at this point, highly recommended.
> +Both modules and projects are likely to divide further with each release.

I just did: #270256
