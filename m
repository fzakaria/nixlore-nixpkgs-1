From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Mon, 23 Jun 2025 16:18:31 +0000
Message-ID: <419149.rc2162001241@nixpkgs.nixlore.dev>
In-Reply-To: <419149.rc2161478336@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.rc2161478336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2162001241
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -105,7 +104,7 @@ in
>            the default configuration. It's also possible to refer to
>            environment variables
>            (defined in [](#opt-services.searx.environmentFile))
> -          using the syntax `@VARIABLE_NAME@`.
> +          using the syntax `$\{VARIABLE_NAME}`.

I didn't. Would you have a suggestion for a configuration file I could use to test? It passes with a standard config
