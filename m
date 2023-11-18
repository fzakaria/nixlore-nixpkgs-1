From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 04:29:23 +0000
Message-ID: <265783.rc1398069884@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398061367@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398061367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398069884
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    secrets = {
> +      ldap = mkOption rec {
> +        type = types.str;
> +        description = "Auth for the LDAP, has value defined in {option}`pw_env";

Also `pw_env` no longer exists. This description just didn't get updated when moving away from using `EnvironmentFile`.
