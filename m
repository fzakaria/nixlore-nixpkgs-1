From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Tue, 28 Jan 2025 14:53:34 +0000
Message-ID: <374070.rc1932318137@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923009615@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923009615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1932318137
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    command = mkOption {
> +      type = types.str;
> +      default = "sync";
> +      description = "The recyclarr command to run (e.g., sync).";
> +    };
> +
> +    configFile = mkOption {

Yeah, not sure why its documentation isn't surfaced in the manual/better documented. If the current usage in other modules isn't enough "documentation", I can walk you through its usage
