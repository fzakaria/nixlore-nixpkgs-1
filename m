From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Sat, 10 Feb 2024 23:15:34 +0000
Message-ID: <287873.rc1485355344@nixpkgs.nixlore.dev>
In-Reply-To: <287873.patch.d6506891cc83@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev> <287873.patch.d6506891cc83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#discussion_r1485355344
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -31,6 +31,30 @@ in
>        '';
>      };
>  
> +    user = mkOption {
> +      type = types.str;
> +      default = "lldap";
> +      description = lib.mdDoc ''
> +        User under which lldap should run (default lldap)

These descriptions should end with a dot (full sentences).
