From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Tue, 21 Jan 2025 03:13:27 +0000
Message-ID: <374070.rc1923009854@nixpkgs.nixlore.dev>
In-Reply-To: <374070.patch.77163c220560@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.patch.77163c220560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1923009854
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,141 @@
> [...]
> +        Path to a compatible recyclarr configuration file.
> +        The file should be a valid YAML configuration following the recyclarr specification.
> +        For detailed configuration options and examples, see the
> +        [official configuration reference](https://recyclarr.dev/wiki/yaml/config-reference/).
> +      '';
> +    };
> +
> +    workingDir = mkOption {

Is there a use case for changing it?
