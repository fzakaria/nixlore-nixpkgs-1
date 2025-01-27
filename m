From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Mon, 27 Jan 2025 20:29:22 +0000
Message-ID: <374070.rc1931149123@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923009854@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923009854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1931149123
X-GitHub-Login: omares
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

If not specified, the recyclarr executable will use the directory where the binary file is located as the working directory. I assumed that if a specify location is defined, users should have the option to change it.
