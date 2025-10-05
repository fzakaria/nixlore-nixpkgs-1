From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 05 Oct 2025 16:55:15 +0000
Message-ID: <347353.rc2404569675@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2404569675
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,295 @@
> [...]
> +      };
> +      default = { };
> +      description = ''
> +        Attribute set containing paths to files to add to the environment of linkwarden.
> +        The files are not added to the nix store, so they can be used to pass secrets to linkwarden.
> +        Refer to the [documentation](https://docs.linkwarden.app/self-hosting/environment-variables) for options.
> +
> +        Linkwarden needs at least a nextauth secret. To set a database password use POSTGRES_PASSWORD:

There's a missing piece of text here
