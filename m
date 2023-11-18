From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 21:51:34 +0000
Message-ID: <265783.rc1398276365@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398061643@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398061643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398276365
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +            example = "(memberOf=cn=sales,ou=groups,dc=example,dc=com)";
> +            default = "";
> +          };
> +
> +          groups = mkOption {
> +            type = types.bool;
> +            default = false;
> +            description = lib.mdDoc "Sync groups.";

Longer than two words as this attribute is being turned into json.
