From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: add `shell` parameter
Date: Wed, 02 Jul 2025 16:50:19 +0000
Message-ID: <421834.rc2180539761@nixpkgs.nixlore.dev>
In-Reply-To: <421834.patch.b203995b2511@nixpkgs.nixlore.dev>
References: <421834@nixpkgs.nixlore.dev> <421834.patch.b203995b2511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421834#discussion_r2180539761
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -315,6 +315,21 @@ rec {
> [...]
> +      /*
> +        The path to a custom shell binary.
> +
> +        :::{.note}
> +        You probably need to unset `bashOptions`.
> +        :::
> +        :::{.note}
> +        Shellcheck only supports some shell types.

What's the implication? Does `writeShellApplication` *only* support shells supported by Shellcheck? Or is a non-supported shell just not checked?

Let's make that clearer.
