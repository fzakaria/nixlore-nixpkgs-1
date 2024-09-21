From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/reposilite: init module
Date: Sat, 21 Sep 2024 23:29:32 +0000
Message-ID: <340558.rc1769672262@nixpkgs.nixlore.dev>
In-Reply-To: <340558.patch.6460e720edfe@nixpkgs.nixlore.dev>
References: <340558@nixpkgs.nixlore.dev> <340558.patch.6460e720edfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340558#discussion_r1769672262
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
> @@ -0,0 +1,253 @@
> [...]
> +      '';
> +      example = ''
> +        [
> +          "admin:password"
> +        ]
> +      '';
> +      type = types.listOf types.str;
> +    };

It would be great if we could somehow make this take a file or collection of files instead of text. Text will end up the nix store, available for all users on the system.
