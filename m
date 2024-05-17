From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Fri, 17 May 2024 18:19:13 +0000
Message-ID: <263375.rc1605400112@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.1dd4d2283e09@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.1dd4d2283e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1605400112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pqos-wrapper.nix b/nixos/modules/programs/pqos-wrapper.nix
> @@ -0,0 +1,27 @@
> [...]
> +    enable = lib.mkEnableOption "PQoS Wrapper for BenchExec";
> +    package = lib.mkPackageOption pkgs "pqos-wrapper" { };
> +  };
> +
> +  config =
> +    let
> +      cfg = config.programs.pqos-wrapper;
> +    in

Normally we place this let in straight after the argument list at the top, so before options and config.
