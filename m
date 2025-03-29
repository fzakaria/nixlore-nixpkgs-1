From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Sat, 29 Mar 2025 09:16:02 +0000
Message-ID: <394041.rc2019759191@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019373187@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019373187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019759191
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +              {
> +                host = "localhost";
> +                dbname = "postgres";
> +              }
> +            '';
> +          };
> +
> +          # This should not be used; use jwtSecretFile instead.

I already added it into the description of the `settings` option as a note. Same for `db-uri.password` in the description of `db-uri`.

The comment here is really just for someone reading the code, so i guess we can keep it as the comment.
