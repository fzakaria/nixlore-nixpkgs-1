From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Wed, 13 Nov 2024 21:31:20 +0000
Message-ID: <347353.rc1841197729@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r1841197729
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,221 @@
> [...]
> +
> +    database = {
> +      enable =
> +        mkEnableOption "the postgresql database for use with Linkwarden. See {option}`services.postgresql`"
> +        // {
> +          default = true;
> +        };
> +      createDB = mkEnableOption "the automatic creation of the database for Linkwarden." // {

That 'the' should be capitalized
