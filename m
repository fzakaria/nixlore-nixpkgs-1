From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-doctor: 2.0.4 -> 7.0.8
Date: Thu, 10 Jul 2025 23:36:43 +0000
Message-ID: <422258.rc2199003390@nixpkgs.nixlore.dev>
In-Reply-To: <422258.patch.96bbead009d3@nixpkgs.nixlore.dev>
References: <422258@nixpkgs.nixlore.dev> <422258.patch.96bbead009d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422258#discussion_r2199003390
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansible-doctor/package.nix b/pkgs/by-name/an/ansible-doctor/package.nix
> @@ -44,14 +34,23 @@ python3.pkgs.buildPythonApplication rec {
>      pathspec
>      python-json-logger
>      ruamel-yaml
> +    dynaconf
> +    gitpython
> +    structlog

Nit: keep lists sorted (especially, if they already are).
