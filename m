From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Installation manual fix
Date: Sat, 05 Jul 2025 04:42:13 +0000
Message-ID: <422559.rc2186643846@nixpkgs.nixlore.dev>
In-Reply-To: <422559.patch.855b9f75fb0d@nixpkgs.nixlore.dev>
References: <422559@nixpkgs.nixlore.dev> <422559.patch.855b9f75fb0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422559#discussion_r2186643846
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -357,11 +357,11 @@ Use the following commands:
> [...]
> -    This command accepts an optional `--flake` option, to also generate a
> -    `flake.nix` file, if you want to set up a flake-based configuration.
>  
>      The command `nixos-generate-config` can generate an initial
> -    configuration file for you:
> +    configuration file for you. If you want you can generate a flake-based
> +    configuration by adding the `--flake` option to this command. This will
> +    also generate a `flake.nix` file.

The wording here is weird. You've not separated the dependent and independent clauses with a comma, the last sentence is contextually disjointed from the rest of the paragraph, and it feels a bit too personal for a manual. Could you just reorder the two sections instead of rewriting them?
