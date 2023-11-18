From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 23:57:40 +0000
Message-ID: <265783.rc1398291051@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398061984@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398061984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398291051
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +          userPath = mkOption {
> +            type = types.str;
> +            description = lib.mdDoc "User directory, relative to root.";
> +            default = "ou=users";
> +          };
> +          userObjectClass = mkOption {
> +            type = types.str;
> +            description = lib.mdDoc "A class that users will have.";

Done
