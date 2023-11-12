From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 23:18:39 +0000
Message-ID: <265783.rc1390504820@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390324662@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390324662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390504820
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,346 @@
> [...]
> +        };
> +        filter = mkOption {
> +          type = types.str;
> +          description = lib.mdDoc "Filter for groups.";
> +          example = "(cn=sales)";
> +        };
> +      };
> +    };

Just realised that I cna do ``ldap_data`` jsut fine as it gets set by the env var regardless.
