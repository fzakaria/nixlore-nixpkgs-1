From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bonsaid: init
Date: Thu, 19 Dec 2024 09:20:14 +0000
Message-ID: <347818.rc1891416964@nixpkgs.nixlore.dev>
In-Reply-To: <347818.rc1885045566@nixpkgs.nixlore.dev>
References: <347818@nixpkgs.nixlore.dev> <347818.rc1885045566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347818#discussion_r1891416964
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/bonsaid.nix b/nixos/modules/services/desktops/bonsaid.nix
> @@ -0,0 +1,167 @@
> [...]
> +      default = [ ];
> +      description = ''
> +        Extra flags to pass to `bonsaid`, such as `[ "-v" ]` to enable verbose logging.
> +      '';
> +    };
> +    settings = mkOption {
> +      type = types.listOf transitionType;
> +      default = [ ];

the service should start with `settings` empty (untested), but it will surely be useless. good call to remove the default here.
