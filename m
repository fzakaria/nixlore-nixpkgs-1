From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Fri, 17 May 2024 18:20:47 +0000
Message-ID: <263375.rc1605401565@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.88d736df69da@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.88d736df69da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1605401565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
> @@ -0,0 +1,98 @@
> [...]
> +, pkgs
> +, config
> +, options
> +, ...
> +}:
> +let
> +  cfg = config.programs.benchexec;
> +  opt = options.programs.benchexec;

If we use opt just once, we can also hardcode
